<div align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/Rabbit-Spec/Portal-High-Bitrate-Docker/main/app/static/readme-icon-dark.png" />
    <source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/Rabbit-Spec/Portal-High-Bitrate-Docker/main/app/static/readme-icon-light.png" />
    <img src="https://raw.githubusercontent.com/Rabbit-Spec/Portal-High-Bitrate-Docker/main/app/static/readme-icon-light.png" width="110" height="110" alt="PortalHighBitrate Icon" />
  </picture>
  <h1>PortalHighBitrate</h1>
  <p><strong>Unlock PS Portal LAN streaming bitrate limit (ASUS KoolCenter Plugin)</strong></p>

  <p><a href="https://github.com/Rabbit-Spec/Portal-High-Bitrate-ASUSGO/releases"><img src="https://img.shields.io/github/v/release/Rabbit-Spec/Portal-High-Bitrate-ASUSGO?label=Version&color=00B4D8&style=flat-square" alt="Version" /></a> <img src="https://img.shields.io/badge/Platform-KoolCenter%20hnd%20%7C%20ARMv7%20%26%20ARM64-7209B7?style=flat-square" alt="Platform" /> <img src="https://img.shields.io/badge/License-GPL--3.0-2EC4B6?style=flat-square" alt="License: GPL-3.0" /> <a href="https://space.bilibili.com/7135720"><img src="https://img.shields.io/badge/Bilibili-汤圆__Lyric-FB7299?style=flat-square" alt="Bilibili" /></a></p>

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
- **Zero-Overhead Direct Handoff**: Rewrites negotiation packets on the router bridge (`br0`) only during handshake and hands streaming traffic straight back to switch/Wi-Fi hardware with zero ongoing router CPU load.
- **LAN Device Discovery**: Merges router ARP, DHCP leases, static reservations, and custom ASUS client aliases with Sony / PlayStation / PS Portal OUI tagging so you can pick PS5 and PS Portal directly from dropdown lists.
- **Automatic Session & Firewall Recovery**: Stays in standby, applies the target bitrate on each connection, returns to standby within seconds after disconnecting, and automatically restores `iptables` bypass guards upon firewall reload (`SIGUSR1`).
- **Persistent Config & Clean Removal**: Stores settings in KoolCenter DBus across reboots and upgrades; uninstalling stops the engine, restores ARP, and cleans up all rules and DBus keys.

---

## Installation & Uninstallation

### Supported Platform & Tested Hardware

| Item | Details |
| :--- | :--- |
| Target Platforms | All-in-one package for `hnd` (Broadcom), `mtk` (MediaTek), and `qca` / `ipq32` / `ipq64` (Qualcomm); excludes legacy Linux 2.6.36 `arm384` |
| Binary Format | Bundles static `musl` binaries for both `armv7` and `aarch64` (`portal_engine_arm` + `portal_engine_arm64`), auto-probed and selected during install |
| Verification & Notes | Hardware-verified on Broadcom `hnd` (ASUS GT-BN96X, `3.0.0.6.102_42033` + KoolCenter v1.9.66); `mtk` / `qca` / `ipq32` / `ipq64` use universal static binaries—if hardware offload affects packet capture, enable Debug Logging and use Export Diag Report |

### Offline Installation

1. Download `portalbitrate.tar.gz` from [Releases](https://github.com/Rabbit-Spec/Portal-High-Bitrate-ASUSGO/releases).
2. Open your router admin UI, go to **SoftCenter → Offline Install**, and upload `portalbitrate.tar.gz`.
3. To uninstall, remove **PortalHighBitrate** from SoftCenter or run `/koolshare/scripts/uninstall_portalbitrate.sh` via SSH.

---

## Usage

1. Ensure PS5 (or PS5 Pro) and PS Portal are on the same Layer-2 LAN (default bridge `br0`) and disable **AP Isolation / Client Isolation** on your router. Wired Ethernet is recommended for PS5.
2. Open **PortalHighBitrate** in SoftCenter (supports `ASUSWRT`, `ROG`, `TS`, and `TUF` skins as well as UI4).
3. Click **Refresh LAN Devices** and select your **PS5** and **PS Portal** from the dropdowns (or enter their IPs manually). You only need to select or enter IPs—MAC addresses are automatically learned and remembered.
4. Choose a target bitrate (`65 Mbps` / `100 Mbps` / `200 Mbps`) and click **Save & Start**. The status badge switches to **Auto Standby** (auto-start on boot is enabled automatically). When a saved configuration is stopped, click **Start Service** to resume; while running, editing any field enables **Save & Apply**.
5. If PS Portal is already streaming, disconnect and reconnect to PS5 once for the new bitrate to take effect. To disable the service, click **Stop Service**—this automatically stops the engine, clears auto-start, resets ARP, and removes any leftover firewall guards.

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
- **Related Projects**: [Rabbit-Spec/Portal-High-Bitrate-Docker](https://github.com/Rabbit-Spec/Portal-High-Bitrate-Docker) · [Rabbit-Spec/SysPulse-macOS](https://github.com/Rabbit-Spec/SysPulse-macOS)
- **License**: Released under the GPL-3.0 License.
- **Protocol Reference**: [atameric/ps5-portal-high-bitrate](https://github.com/atameric/ps5-portal-high-bitrate)
