<div align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/Rabbit-Spec/Portal-High-Bitrate-Docker/main/app/static/readme-icon-dark.png" />
    <source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/Rabbit-Spec/Portal-High-Bitrate-Docker/main/app/static/readme-icon-light.png" />
    <img src="https://raw.githubusercontent.com/Rabbit-Spec/Portal-High-Bitrate-Docker/main/app/static/readme-icon-light.png" width="110" height="110" alt="PortalHighBitrate Icon" />
  </picture>
  <h1>PortalHighBitrate</h1>
  <p><strong>Unlock PS Portal LAN streaming bitrate limit (ASUS KoolCenter Plugin)</strong></p>

  <p><a href="https://github.com/Rabbit-Spec/Portal-High-Bitrate-ASUSGO/releases"><img src="https://img.shields.io/github/v/release/Rabbit-Spec/Portal-High-Bitrate-ASUSGO?label=Version&color=00B4D8&style=flat-square" alt="Version" /></a> <img src="https://img.shields.io/badge/Platform-KoolCenter%206%20Platforms%20%7C%20ARMv7%20%26%20ARM64-7209B7?style=flat-square" alt="Platform" /> <img src="https://img.shields.io/badge/License-GPL--3.0-2EC4B6?style=flat-square" alt="License: GPL-3.0" /> <a href="https://space.bilibili.com/7135720"><img src="https://img.shields.io/badge/Bilibili-汤圆__Lyric-FB7299?style=flat-square" alt="Bilibili" /></a></p>

  <p><a href="https://github.com/Rabbit-Spec/Portal-High-Bitrate-ASUSGO/blob/main/README.md">简体中文</a> · <strong>English</strong></p>
</div>

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/Rabbit-Spec/Portal-High-Bitrate-ASUSGO/main/docs/banner-dark.jpg" />
    <source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/Rabbit-Spec/Portal-High-Bitrate-ASUSGO/main/docs/banner-light.jpg" />
    <img src="https://raw.githubusercontent.com/Rabbit-Spec/Portal-High-Bitrate-ASUSGO/main/docs/banner-light.jpg" width="860" alt="PortalHighBitrate Banner" />
  </picture>
</p>

---

## Features

- **Native Router Execution**: Runs directly on ASUSWRT-Merlin / KoolCenter firmware without requiring an external NAS, soft router, or Docker host.
- **Unlock Streaming Bitrate**: Removes PS Portal's default ~25 Mbps LAN streaming cap and supports switching between `65 Mbps`, `100 Mbps`, and `200 Mbps` to reduce motion blur and compression artifacts. No console jailbreak or hardware modification required.
- **Dual-Mode Adaptation**: On the same LAN, rewrites handshake bitrate fields via temporary ARP steering and `iptables` / `nftables` guards, drains smoothly, and hands traffic back to Layer-2 hardware forwarding with negligible ongoing router CPU load. Across subnets (double NAT, cross-VLAN, or VPN), automatically switches to Layer-3 `NFQUEUE` mode (with `--queue-bypass` fallback and `nftables` / `iptables` support) handling only `UDP/9296` handshake packets.
- **LAN Device Discovery**: Merges router ARP, DHCP leases, static reservations, and custom ASUS client aliases with Sony / PlayStation / PS Portal OUI tagging so you can pick PS5 and PS Portal IPs directly from dropdowns while MAC addresses are learned and remembered automatically.
- **Session Awareness & Self-Healing**: Runs in standby, applies the target bitrate on each connection, and returns to standby within seconds after disconnecting. Supports multi-AP roaming ARP re-steering, inbound fallback forwarding and PS5 address self-healing after returning to direct mode, automatic listener refresh on bridge IP change, and `iptables` / `nftables` guard recovery upon firewall reload (`SIGUSR1`).
- **Persistent Config & Clean Removal**: Stores settings in KoolCenter DBus across reboots and upgrades; stopping or uninstalling stops the engine, restores direct ARP, and removes temporary `iptables` / `nftables` rules and DBus keys.

---

## Installation & Uninstallation

### Supported Platforms & Tested Devices

| Item | Details |
| :--- | :--- |
| Supported Platforms | `hnd` (Broadcom), `arm384` (legacy Broadcom), `mtk` (MediaTek), `qca` / `ipq32` / `ipq64` (Qualcomm) |
| Architecture | Single package bundles `armv7` and `aarch64` static binaries, auto-selected during installation |
| Tested Devices | **Broadcom**: BN96X, BE88U, BE86U, AX88U, AC88U<br>**Qualcomm**: BE6500<br>**MTK**: GS7 |
| Notes | `arm384` (Linux 2.6.36) supports same-LAN L2 mode only; if hardware offload interferes on other platforms, enable Debug Logging and export a diagnostic report |

### Offline Installation

1. Download `portalbitrate.tar.gz` from [Releases](https://github.com/Rabbit-Spec/Portal-High-Bitrate-ASUSGO/releases).
2. Open your router admin UI, go to **SoftCenter → Offline Install**, and upload `portalbitrate.tar.gz`.
3. To uninstall, remove **PortalHighBitrate** from SoftCenter or run `/koolshare/scripts/uninstall_portalbitrate.sh` via SSH.

---

## Usage

1. Keeping PS5 (or PS5 Pro) and PS Portal on the same Layer-2 LAN (default bridge `br0`, **AP Isolation / Client Isolation** disabled, wired Ethernet recommended for PS5) is preferred. Cross-subnet topologies such as double NAT, cross-VLAN, or VPN automatically use Layer-3 `NFQUEUE` mode (except legacy `arm384` kernels, which support same-LAN L2 mode only).
2. Open **PortalHighBitrate** in SoftCenter (supports `ASUSWRT`, `ROG`, `TS`, and `TUF` skins as well as UI4; toggle UI language between `EN` and `中文` in the top-right corner).
3. Click **Refresh Devices** and select your **PS5** and **PS Portal** from the dropdowns (or enter their IPs manually). You only need to select or enter IPs—MAC addresses are automatically learned and remembered.
4. Choose a target bitrate (`65 Mbps` / `100 Mbps` / `200 Mbps`) and click **Save & Start**. The status badge switches to **Auto Standby** (auto-start on boot is enabled automatically). When a saved configuration is stopped, click **Start Service** to resume; while running, editing any field enables **Save & Apply**.
5. If PS Portal is already streaming, disconnect and reconnect to PS5 once for the new bitrate to take effect. To disable the service, click **Stop Service**—this automatically stops the engine, clears auto-start, resets ARP, and removes any leftover firewall guards.
6. If hardware offload or a complex network prevents the bitrate unlock from taking effect, enable **Debug Logging**, reproduce one connection, and click **Export Diag Report** for troubleshooting.

---

## Build from Source

Engine sources live under `src/`, compiled via `musl` static cross-toolchains (`aarch64-linux-musl-gcc` and `arm-linux-musleabi-gcc`) and packaged with the official `build.py`:

```bash
git clone https://github.com/Rabbit-Spec/Portal-High-Bitrate-ASUSGO.git
cd Portal-High-Bitrate-ASUSGO

# Cross-compile static binaries and package with build.py
./scripts-dev/build-musl.sh

# Or package existing bin/ binaries into a universal multi-platform archive
python3 build.py

# Or target a single platform for upstream SoftCenter submissions
python3 build.py --platform hnd
```

---

## Author & License

- **Author**: [Rabbit-Spec](https://github.com/Rabbit-Spec)
- **Bilibili**: [汤圆_Lyric](https://space.bilibili.com/7135720)
- **Other Platforms**: [iStoreOS / OpenWrt](https://github.com/Rabbit-Spec/Portal-High-Bitrate-iStoreOS) · [Docker / NAS](https://github.com/Rabbit-Spec/Portal-High-Bitrate-Docker) · [macOS Standalone](https://github.com/Rabbit-Spec/Portal-High-Bitrate-macOS)
- **License**: Released under the GPL-3.0 License.
- **Protocol Acknowledgments**: The PS Portal handshake bitrate field concept was inspired by [atameric/ps5-portal-high-bitrate](https://github.com/atameric/ps5-portal-high-bitrate). The C forwarding engine and ASUSWRT router plugin in this project are independent implementations with no code reused from upstream.
