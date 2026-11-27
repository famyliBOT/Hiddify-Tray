import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:hiddify/features/connection/model/connection_failure.dart';
import 'package:hiddify/features/connection/model/connection_status.dart';
import 'package:hiddify/features/system_tray/windows_tray_behavior.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

void main() {
  group('Windows tray icons', () {
    final cases = <(ConnectionStatus, String)>[
      (const ConnectionStatus.connected(), 'connected'),
      (const ConnectionStatus.disconnected(), 'idle'),
      (const ConnectionStatus.connecting(), 'switching'),
      (const ConnectionStatus.disconnecting(), 'switching'),
      (const ConnectionStatus.hotReloading(), 'switching'),
      (const ConnectionStatus.waiting(), 'error'),
      (const ConnectionStatus.noAvailableProxies(), 'error'),
      (const ConnectionStatus.disconnected(ConnectionFailure.missingPrivilege()), 'error'),
    ];

    for (final (status, name) in cases) {
      test('icon for ${status.runtimeType}: $name', () {
        final state = AsyncData<ConnectionStatus>(status);

        for (final dark in [true, false]) {
          final theme = dark ? 'dark' : 'light';

          expect(windowsTrayIconPath(state, dark: dark), 'assets/images/tray_halo_${name}_$theme.ico');
        }
      });
    }

    test('loading uses switching icon', () {
      expect(
        windowsTrayIconPath(const AsyncLoading<ConnectionStatus>(), dark: true),
        'assets/images/tray_halo_switching_dark.ico',
      );
    });

    test('provider error uses error icon', () {
      expect(
        windowsTrayIconPath(AsyncError<ConnectionStatus>(StateError('test'), StackTrace.empty), dark: true),
        'assets/images/tray_halo_error_dark.ico',
      );
    });
  });

  group('Windows tray toggle policy', () {
    final cases = <(ConnectionStatus, bool)>[
      (const ConnectionStatus.disconnected(), true),
      (const ConnectionStatus.connected(), true),
      (const ConnectionStatus.waiting(), true),
      (const ConnectionStatus.noAvailableProxies(), true),
      (const ConnectionStatus.connecting(), false),
      (const ConnectionStatus.disconnecting(), false),
      (const ConnectionStatus.hotReloading(), false),
    ];

    for (final (status, allowed) in cases) {
      test('toggle policy for ${status.runtimeType}', () {
        expect(windowsTrayCanToggle(AsyncData<ConnectionStatus>(status)), allowed);
      });
    }

    test('loading blocks toggle', () {
      expect(windowsTrayCanToggle(const AsyncLoading<ConnectionStatus>()), isFalse);
    });

    test('provider error allows retry', () {
      expect(windowsTrayCanToggle(AsyncError<ConnectionStatus>(StateError('test'), StackTrace.empty)), isTrue);
    });
  });

  group('Windows tray toggle gate', () {
    test('blocks duplicate click within 500 ms', () async {
      var now = Duration.zero;
      var calls = 0;

      final gate = WindowsTrayToggleGate(elapsed: () => now);

      Future<void> action() async {
        calls++;
      }

      await gate.run(action);

      now = const Duration(milliseconds: 499);
      await gate.run(action);
      expect(calls, 1);

      now = const Duration(milliseconds: 500);
      await gate.run(action);
      expect(calls, 2);
    });

    test('blocks concurrent toggle even after debounce', () async {
      var now = Duration.zero;
      var calls = 0;

      final gate = WindowsTrayToggleGate(elapsed: () => now);
      final pending = Completer<void>();

      final first = gate.run(() async {
        calls++;
        await pending.future;
      });

      now = const Duration(seconds: 1);

      await gate.run(() async {
        calls++;
      });

      expect(calls, 1);

      pending.complete();
      await first;

      await gate.run(() async {
        calls++;
      });

      expect(calls, 2);
    });

    test('releases lock after an exception', () async {
      var now = Duration.zero;
      var calls = 0;

      final gate = WindowsTrayToggleGate(elapsed: () => now);

      await expectLater(gate.run(() => Future<void>.error(StateError('test failure'))), throwsStateError);

      now = const Duration(seconds: 1);

      await gate.run(() async {
        calls++;
      });

      expect(calls, 1);
    });
  });
}
