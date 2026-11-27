import 'package:hiddify/features/connection/model/connection_status.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

String windowsTrayIconPath(AsyncValue<ConnectionStatus> state, {required bool dark}) {
  final status = state.valueOrNull;
  final String name;

  if (state.isLoading) {
    name = 'switching';
  } else if (state.hasError) {
    name = 'error';
  } else {
    name = switch (status) {
      Connected() => 'connected',
      Waiting() || NoAvailableProxies() => 'error',
      Connecting() || Disconnecting() || HotReloading() || null => 'switching',
      Disconnected(:final connectionFailure) => connectionFailure == null ? 'idle' : 'error',
    };
  }

  final theme = dark ? 'dark' : 'light';
  return 'assets/images/tray_halo_${name}_$theme.ico';
}

bool windowsTrayCanToggle(AsyncValue<ConnectionStatus> state) {
  if (state.isLoading) return false;
  if (state.hasError) return true;
  final status = state.valueOrNull;
  return status != null && !status.isSwitching;
}

class WindowsTrayToggleGate {
  WindowsTrayToggleGate({Duration Function()? elapsed}) : _elapsed = elapsed;

  final Duration Function()? _elapsed;
  final Stopwatch _clock = Stopwatch()..start();

  bool _busy = false;
  Duration? _lastStart;

  Future<void> run(Future<void> Function() action) async {
    if (_busy) return;

    final now = _elapsed?.call() ?? _clock.elapsed;
    final last = _lastStart;

    if (last != null && now - last < const Duration(milliseconds: 500)) {
      return;
    }

    _busy = true;
    _lastStart = now;

    try {
      await action();
    } finally {
      _busy = false;
    }
  }
}
