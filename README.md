# Hiddify-Tray

**Unofficial Windows tray enhancement for Hiddify, based on upstream v5.9.15.**

[Original Hiddify project](https://github.com/hiddify/hiddify-app) · [License](LICENSE.md) · [Source changes](https://github.com/famyliBOT/Hiddify-Tray/commit/4259dd47fa007deb6b5abb8633c385f16dcd111b)

## Windows tray enhancements

Connect or disconnect your existing VPN/proxy profile with a single left click on the Windows notification-area icon, without opening the main window.

| Tray screenshot | Connection state |
| :---: | --- |
| <img src="docs/tray-preview/connected.png" width="42" alt="connected tray icon"> | Green — Connected |
| <img src="docs/tray-preview/idle.png" width="42" alt="idle tray icon"> | Gray — Disconnected |
| <img src="docs/tray-preview/switching.png" width="42" alt="switching tray icon"> | Yellow — Switching / loading |
| <img src="docs/tray-preview/error.png" width="42" alt="error tray icon"> | Red — Connection error, waiting or no available proxies |

Actual Windows tray screenshots, cropped to the Hiddify icon.

- Right click opens the context menu, including Dashboard.
- A 500 ms debounce and an in-flight guard prevent repeated toggle requests.
- Eight ICO resources cover four states and light/dark Windows themes.
- Uses Hiddify's existing connection controller and startup settings; no separate companion process or new network core.
- The tray changes target Windows only.

### Validation

Local Windows x64 release build using Flutter 3.38.5 and Dart 3.10.4 succeeded. Static analysis reported no issues; all 22 new tray tests passed. The full suite reported 569 successful tests and two pre-existing failures, unchanged from the upstream baseline (547 successful tests and two failures). Native mTLS smoke coverage was unavailable in that test run.

Manual acceptance covered single-click connect/disconnect, duplicate-click protection, menu behavior, light/dark readability, startup after Windows reboot, and switching back to the original installation. Transient and error icon selection was unit-tested; subsequent screenshots show both icon states in the Windows tray. Their triggering conditions were not separately documented. Instant theme-change handling and backup restoration were not separately tested.

### Availability

Source code is published in the [windows-tray branch](https://github.com/famyliBOT/Hiddify-Tray/tree/windows-tray). The first [Windows x64 preview release (v5.9.15-tray.1)](https://github.com/famyliBOT/Hiddify-Tray/releases/tag/v5.9.15-tray.1) is available as an unpacked application ZIP with SHA256SUMS. No fork code signing or clean-machine installation test yet; back up existing Hiddify data and close any running copy before testing. Official Hiddify downloads listed below do **not** contain these modifications. Existing upstream releases and future fork releases should not be confused. No official endorsement is implied.

## О проекте

Hiddify-Tray — неофициальная модификация Hiddify 5.9.15 для Windows. Один левый клик по значку в системном трее включает или отключает VPN без открытия главного окна. Правый клик открывает контекстное меню.

| Значок в трее | Состояние |
| :---: | --- |
| <img src="docs/tray-preview/connected.png" width="42" alt="connected tray icon"> | Зелёный — подключено |
| <img src="docs/tray-preview/idle.png" width="42" alt="idle tray icon"> | Серый — отключено |
| <img src="docs/tray-preview/switching.png" width="42" alt="switching tray icon"> | Жёлтый — переключение или загрузка |
| <img src="docs/tray-preview/error.png" width="42" alt="error tray icon"> | Красный — ошибка, ожидание или отсутствие доступных прокси |

Реальные скриншоты системного трея Windows, обрезанные до значка Hiddify.

Предусмотрены защита от повторного клика (500 мс и блокировка параллельных операций), значки для светлой и тёмной темы и открытие главного окна через меню. Используются штатные механизм подключения и настройки автозапуска Hiddify; отдельное приложение-посредник не требуется.

**Проверки:** сборка Windows x64 и статический анализ успешны, 22 из 22 новых тестов пройдены. Общий прогон — 569 успешных тестов и два исходных сбоя, без новых выявленных сбоев. Проверены подключение одним кликом, контекстное меню, автозапуск после перезагрузки и переход на оригинальную версию. Аварийная и переходная индикация проверялась автоматическими тестами; последующие скриншоты показывают оба состояния в реальном трее. Условия их появления отдельно не документировались. Восстановление данных из резервной копии и нативный mTLS отдельно не подтверждены.

**Статус:** исходный код опубликован; доступен первый [предварительный релиз v5.9.15-tray.1 для Windows x64](https://github.com/famyliBOT/Hiddify-Tray/releases/tag/v5.9.15-tray.1) в формате ZIP с SHA256SUMS. Подпись форка и установка на чистом компьютере пока не проверены; перед запуском сохраните данные Hiddify и завершите работающий экземпляр. Официальные загрузки Hiddify ниже не содержат нашей модификации.

## Attribution and license / Авторство и лицензия

All upstream credit belongs to [Hiddify and its contributors](https://github.com/hiddify/hiddify-app). This non-commercial fork retains the upstream [Hiddify Extended GNU General Public License v3](LICENSE.md). The tray ring concept was visually inspired by [HaloBattery](https://github.com/HeyOkay/HaloBattery); the fork's ICO assets were generated independently. Upstream README is preserved below for attribution and reference.

---

# Upstream Hiddify documentation / Документация оригинального проекта

<div dir="ltr" align=center>

[**فارسی 🇮🇷**](README_fa.md) / [**Русский 🇷🇺**](README_ru.md) / [**简体中文 🇨🇳**](README_cn.md) / [**日本語 🇯🇵**](README_ja.md) / [**Português-BR 🇧🇷**](README_br.md)

</div>
<br>

<p align="center"><img src="https://raw.githubusercontent.com/hiddify/hiddify.com/main/docs/assets/hiddify-app-logo.svg" width=56% alt="Hiddify" /></p>
<br>

<div align="center">

[![GP-Installs](https://img.shields.io/endpoint?color=green&logo=google-play&logoColor=green&url=https%3A%2F%2Fplay.cuzi.workers.dev%2Fplay%3Fi%3Dapp.hiddify.com%26l%3DGoogle%2520Play%26m%3D%24shortinstalls&style=flat-square)](https://play.google.com/store/apps/details?id=app.hiddify.com) [![Downloads](https://img.shields.io/github/downloads/hiddify/hiddify-app/total?style=flat-square&logo=github)](https://github.com/hiddify/hiddify-app/releases/) [![Last Version](https://img.shields.io/github/release/hiddify/hiddify-app/all.svg?style=flat-square)](https://github.com/hiddify/hiddify-app/releases/) [![Last Release Date](https://img.shields.io/github/release-date/hiddify/hiddify-app.svg?style=flat-square)](https://github.com/hiddify/hiddify-app/releases/) [![commits](https://img.shields.io/github/commit-activity/m/hiddify/hiddify-app?style=flat-square)](https://github.com/hiddify/hiddify-app/commits/)
[![YouTube](https://img.shields.io/badge/YouTube-@hiddify-FF0000?style=flat-square&logo=youtube)](https://www.youtube.com/@hiddify) [![Telegram Channel](https://img.shields.io/endpoint?label=Channel&style=flat-square&url=https%3A%2F%2Ftg.sumanjay.workers.dev%2Fhiddify&color=blue)](https://telegram.dog/hiddify) [![Telegram Group](https://img.shields.io/endpoint?color=neon&label=Support%20Group&style=flat-square&url=https%3A%2F%2Ftg.sumanjay.workers.dev%2Fhiddify_board)](https://telegram.dog/hiddify_board/5)

</div>

## What is the Hiddify app?

The Hiddify app is a free, open-source and ad-free proxy and VPN client for **Android, iOS, Windows, macOS and Linux**. It is built on [sing-box](https://github.com/SagerNet/sing-box) and works with almost every protocol and subscription format, so you can use it with any proxy panel, including [Hiddify Manager](https://github.com/hiddify/Hiddify-Manager).

<div align=center>
<img width=90% alt="Hiddify app" src="docs/demo-en.webp">
</div>

## 🚀 Main features

- ✈️ **One app on every device:** Android (phones and Android TV), iOS, Windows, macOS and Linux.
- 🎁 **Free profiles:** connect without a server of your own with the built-in free WARP and Psiphon profiles.
- 🟡 **Many protocols:** VLESS, VMess, Trojan, Reality, Shadowsocks, Hysteria2, TUIC, WireGuard, SSH, AnyTLS and more, with the latest [Xray-core](https://github.com/XTLS/Xray-core) and sing-box features such as [VLESS encryption](https://github.com/hiddify/hiddify-sing-box/blob/v5/docs/hiddify/features/protocols/vless-encryption.en.md).
- 🔗 **Every subscription format:** sing-box, V2Ray (Base64 or plain links), Clash and Clash Meta, with automatic subscription updates.
- 🔍 **Automatic server choice:** the app tests every server and picks the fastest one; you can also choose a server yourself.
- 🛡 **Extra security and proxy unblocker** options for countries with strong filtering, with ready rules for Iran, China, Russia and other regions.
- 🔀 **VPN or proxy mode,** per-app routing on Android, and connection sharing with other devices on your network.
- 📊 **Profile details:** remaining days and data for each subscription.
- 🌍 **30 languages,** dark and light themes.
- 💻 **[HiddifyCli](https://hiddify.com/app/HiddifyCli-guide/)** for servers and computers without a desktop.
- ⭐ **Open source, secure and community driven,** available on the official stores.

## 🛍️ Get it on the stores

<a href="https://apps.apple.com/us/app/hiddify-proxy-vpn/id6596777532?platform=iphone"><img height=50px src="https://github.com/user-attachments/assets/a7c62126-07ce-4f18-8197-bbb672f6d8be" alt="App Store"></a>&nbsp;&nbsp;&nbsp;&nbsp;<a href="https://play.google.com/store/apps/details?id=app.hiddify.com"><img height=50px src="docs/google-play-badge.png" alt="Google Play"></a>&nbsp;&nbsp;&nbsp;&nbsp;<a href="https://apps.microsoft.com/detail/9ndgwm32bnxk" target="_blank"><img height=50px src="https://github.com/hiddify/hiddify-next/assets/125398461/620750bb-4459-41b5-9f86-ba82119345b8" alt="Microsoft Store"></a>

## 📥 Direct download

Files from the [latest release](https://github.com/hiddify/hiddify-app/releases/latest):

<div align=left>
<table>
    <thead align=left>
        <tr>
            <th>OS</th>
            <th>Download</th>
        </tr>
    </thead>
    <tbody align=left>
        <tr>
            <td>Android</td>
            <td>
                <a href="https://github.com/hiddify/hiddify-app/releases/latest/download/Hiddify-Android-universal.apk"><img src="https://img.shields.io/badge/APK-Universal-044d29.svg?logo=android"></a><br>
                <a href="https://github.com/hiddify/hiddify-app/releases/latest/download/Hiddify-Android-arm64.apk"><img src="https://img.shields.io/badge/APK-ARMv8-168039.svg?logo=android"></a><br>
                <a href="https://github.com/hiddify/hiddify-app/releases/latest/download/Hiddify-Android-arm7.apk"><img src="https://img.shields.io/badge/APK-ARMv7-45bf55.svg?logo=android"></a><br>
                <a href="https://github.com/hiddify/hiddify-app/releases/latest/download/Hiddify-Android-x86_64.apk"><img src="https://img.shields.io/badge/APK-x64-96ed89.svg?logo=android"></a>
            </td>
        </tr>
        <tr>
            <td>iOS</td>
            <td>
                <a href="https://apps.apple.com/us/app/hiddify-proxy-vpn/id6596777532"><img src="https://img.shields.io/badge/App_Store-iPhone_and_iPad-0D96F6.svg?logo=apple"></a><br>
                <a href="https://github.com/hiddify/hiddify-app/releases/latest/download/Hiddify-iOS.ipa"><img src="https://img.shields.io/badge/IPA-Universal-c0c0c0.svg?logo=ios"></a>
            </td>
        </tr>
        <tr>
            <td>Windows</td>
            <td>
                <a href="https://github.com/hiddify/hiddify-app/releases/latest/download/Hiddify-Windows-Setup-x64.exe"><img src="https://img.shields.io/badge/Setup-x64-2d7d9a.svg?logo=windows"></a><br>
                <a href="https://github.com/hiddify/hiddify-app/releases/latest/download/Hiddify-Windows-Setup-x64.Msix"><img src="https://img.shields.io/badge/MSIX-x64-0078d7.svg?logo=windows"></a><br>
                <a href="https://github.com/hiddify/hiddify-app/releases/latest/download/Hiddify-Windows-Portable-x64.zip"><img src="https://img.shields.io/badge/Portable-x64-67b7d1.svg?logo=windows"></a>
            </td>
        </tr>
        <tr>
            <td>macOS</td>
            <td>
                <a href="https://apps.apple.com/us/app/hiddify-proxy-vpn/id6596777532"><img src="https://img.shields.io/badge/App_Store-Apple_Silicon-D33A54.svg?logo=apple"></a><br>
                <a href="https://github.com/hiddify/hiddify-app/releases/latest/download/Hiddify-MacOS.dmg"><img src="https://img.shields.io/badge/DMG-Universal-ea005e.svg?logo=apple"></a><br>
                <a href="https://github.com/hiddify/hiddify-app/releases/latest/download/Hiddify-MacOS-Installer.pkg"><img src="https://img.shields.io/badge/PKG-Universal-bc544b.svg?logo=apple"></a>
            </td>
        </tr>
        <tr>
            <td>Linux</td>
            <td>
                <a href="https://github.com/hiddify/hiddify-app/releases/latest/download/Hiddify-Linux-x64.AppImage"><img src="https://img.shields.io/badge/AppImage-x64-f84e29.svg?logo=linux"></a><br>
                <a href="https://github.com/hiddify/hiddify-app/releases/latest/download/Hiddify-Debian-x64.deb"><img src="https://img.shields.io/badge/Deb_Package-x64-FF9966.svg?logo=debian"></a>
            </td>
        </tr>
    </tbody>
</table>
</div>

## ⚙️ Installation and tutorials

Step-by-step guides for every device, with pictures, are on our website:

- [How to install the Hiddify app](https://hiddify.com/app/How-to-install-Hiddify-app/) (Android, iPhone, Windows, macOS, Linux)
- [How to use the Hiddify app](https://hiddify.com/app/How-to-use-Hiddify-app/) (add a profile, connect, choose a server, settings)
- [All app tutorials and videos](https://hiddify.com/app/)

<div align="center">

<a href="https://hiddify.com/app/"><img width="100%" alt="hiddify.com" src="docs/tutorials-en.webp" /></a>

</div>

## 🌎 Translations

The app is available in 30 languages. You can improve a language or add a new one by editing the JSON files in [`assets/translations`](assets/translations) or with the [Inlang online editor](https://fink.inlang.com/github.com/hiddify/hiddify-app) [![Translate with Inlang](https://img.shields.io/badge/%20-%20-3ECF8E?logo=i18next&logoColor=white)](https://fink.inlang.com/github.com/hiddify/hiddify-app).

## ✏️ Acknowledgements

We sincerely thank the contributors of these projects; their solid foundation and features made this app possible:

- [sing-box](https://github.com/SagerNet/sing-box)
- [Xray](https://github.com/XTLS/Xray-core)
- [sing-box for Android](https://github.com/SagerNet/sing-box-for-android)
- [sing-box for Apple](https://github.com/SagerNet/sing-box-for-apple)
- [Clash](https://github.com/Dreamacro/clash)
- [Clash Meta](https://github.com/MetaCubeX/Clash.Meta)
- [FClash](https://github.com/Fclash/Fclash)
- Our sing-box fork, [hiddify-sing-box](https://github.com/hiddify/hiddify-sing-box), with work from these projects ([full list](https://github.com/hiddify/hiddify-sing-box#credits)):
  - [shtorm-7/sing-box-extended](https://github.com/shtorm-7/sing-box-extended) with [connect-ip-go](https://github.com/shtorm-7/connect-ip-go), [sing-dns](https://github.com/shtorm-7/sing-dns) and [dnscrypt](https://github.com/shtorm-7/dnscrypt): AmneziaWG, WARP, Mieru, XHTTP, SDNS, mKCP, Sudoku, Bond
  - [Leadaxe/sing-box-lx](https://github.com/Leadaxe/sing-box-lx) and [utls-lx](https://github.com/Leadaxe/utls-lx)
  - [reF1nd/sing-box](https://github.com/reF1nd/sing-box)
  - [kyochikuto/sing-box-plus](https://github.com/kyochikuto/sing-box-plus): WARP scanner, TLS fragment
  - [starifly/sing-vmess](https://github.com/starifly/sing-vmess): VLESS encryption
  - [Diniboy1123/usque](https://github.com/Diniboy1123/usque) and [connect-ip-go](https://github.com/Diniboy1123/connect-ip-go): WARP MASQUE
  - [amnezia-vpn/amneziawg-go](https://github.com/amnezia-vpn/amneziawg-go): AmneziaWG
  - [WireGuard](https://git.zx2c4.com/wireguard-go)
  - [refraction-networking/utls](https://github.com/refraction-networking/utls) and [metacubex/utls](https://github.com/metacubex/utls): uTLS
  - [Psiphon-Labs/psiphon-tunnel-core](https://github.com/Psiphon-Labs/psiphon-tunnel-core) and [CluvexStudio/psiphon-tunnel-core](https://github.com/CluvexStudio/psiphon-tunnel-core): Psiphon
  - [CluvexStudio/Aether](https://github.com/CluvexStudio/Aether): Psiphon protocol choices
  - [patterniha/MITM-DomainFronting](https://github.com/patterniha/MITM-DomainFronting): CDN edge server names
  - [dnstt](https://www.bamsoftware.com/software/dnstt/) and [net2share/vaydns](https://github.com/net2share/vaydns): DNSTT, VayDNS
  - [masterking32/MasterDnsVPN](https://github.com/masterking32/MasterDnsVPN): MasterDNS
  - [getlantern/soar](https://github.com/getlantern/soar): Soar
  - [kianmhz/GooseRelayVPN](https://github.com/kianmhz/GooseRelayVPN): GooseRelay
  - [enfein/mieru](https://github.com/enfein/mieru): Mieru
  - [SUDOKU-ASCII/sudoku](https://github.com/SUDOKU-ASCII/sudoku): Sudoku
  - [TrustTunnel](https://github.com/TrustTunnel/TrustTunnel) and [xchacha20-poly1305/sing-trusttunnel](https://github.com/xchacha20-poly1305/sing-trusttunnel): TrustTunnel
  - [Tailscale](https://github.com/tailscale/tailscale)
  - [cretz/bine](https://github.com/cretz/bine): Tor
  - [xtaci/kcp-go](https://github.com/xtaci/kcp-go): mKCP
  - [quic-go](https://github.com/quic-go/quic-go)
  - [gVisor](https://github.com/google/gvisor)
  - [Pion](https://github.com/pion) and [kulikov0/headless-client](https://github.com/kulikov0/headless-client): call tunnel
  - [ameshkov/dnscrypt](https://github.com/ameshkov/dnscrypt): DNSCrypt
  - [pires/go-proxyproto](https://github.com/pires/go-proxyproto): PROXY protocol
  - [shadowsocks/simple-obfs](https://github.com/shadowsocks/simple-obfs): simple-obfs
  - [miekg/dns](https://github.com/miekg/dns): DNS
  - [GFW-knocker](https://github.com/GFW-knocker): WireGuard noise
  - [patterniha/Xray-core](https://github.com/patterniha/xray-core): finalmask `merge`, `oob`
  - [PoriyaVali/mirage](https://github.com/PoriyaVali/mirage): finalmask `mirage`
- [Vazirmatn font by Saber Rastikerdar](https://github.com/rastikerdar/vazirmatn)
- [Others](./pubspec.yaml)

## 🎯 Donation and support

The easiest way to support us is to give this repository a star (⭐) at the top of this page.

<div align=center>
<a href="https://next.ossinsight.io/widgets/official/analyze-repo-stars-history?repo_id=643504282" target="_blank" style="display: block" align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://next.ossinsight.io/widgets/official/analyze-repo-stars-history/thumbnail.png?repo_id=643504282&image_size=auto&color_scheme=dark" width="721" height="auto">
    <img alt="Star History of hiddify/hiddify-app" src="https://next.ossinsight.io/widgets/official/analyze-repo-stars-history/thumbnail.png?repo_id=643504282&image_size=auto&color_scheme=light" width="721" height="auto">
  </picture>
</a>
</div>

We also need financial support for our services. All our work is voluntary, and every donation goes to the development of the project. See our [donation page](https://hiddify.com/donation-and-support/).

## 👩‍🏫 Collaboration and contact

Hiddify is a community-driven project. If you'd like to contribute, please read the [contribution guidelines](./CONTRIBUTING.md). We especially welcome help with **Flutter, Go, iOS development (Swift) and Android development (Kotlin)**.

<div align=center>
<br>

[![Email](https://img.shields.io/badge/Email-contribute@hiddify.com-005FF9?style=flat-square&logo=mail.ru)](mailto:contribute@hiddify.com)
[![Telegram Channel](https://img.shields.io/endpoint?label=Channel&style=flat-square&url=https%3A%2F%2Ftg.sumanjay.workers.dev%2Fhiddify&color=blue)](https://telegram.dog/hiddify)
[![Telegram Group](https://img.shields.io/endpoint?color=neon&label=Support%20Group&style=flat-square&url=https%3A%2F%2Ftg.sumanjay.workers.dev%2Fhiddify_board)](https://telegram.dog/hiddify_board)
[![YouTube](https://img.shields.io/badge/YouTube-@hiddify-FF0000?style=flat-square&logo=youtube)](https://www.youtube.com/@hiddify)
[![X](https://img.shields.io/twitter/follow/hiddify_com?color=%231DA1F2&logo=x&logoColor=white&style=flat-square)](https://twitter.com/intent/follow?screen_name=hiddify_com)

</div>

<p align=center>
We thank everyone who takes part in this project, here on GitHub and the many more outside it. It means a lot to us. ♥
</p>

<p align=center>
<a href="https://github.com/hiddify/hiddify-app/graphs/contributors">
  <img src="https://contrib.rocks/image?repo=hiddify/hiddify-app" alt="Contributors" />
</a>
</p>
<p align=center>
Made with <a target="_blank" href="https://contrib.rocks">Contrib.Rocks</a>
</p>
