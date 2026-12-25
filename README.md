<div align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/Rabbit-Spec/Portal-High-Bitrate-Docker/main/app/static/readme-icon-dark.png" />
    <source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/Rabbit-Spec/Portal-High-Bitrate-Docker/main/app/static/readme-icon-light.png" />
    <img src="https://raw.githubusercontent.com/Rabbit-Spec/Portal-High-Bitrate-Docker/main/app/static/readme-icon-light.png" width="110" height="110" alt="PortalHighBitrate Icon" />
  </picture>
  <h1>PortalHighBitrate</h1>
  <p><strong>解锁 PS Portal 局域网串流码率上限（华硕软件中心插件版）</strong></p>

  <p><a href="https://github.com/Rabbit-Spec/Portal-High-Bitrate-ASUSGO/releases"><img src="https://img.shields.io/github/v/release/Rabbit-Spec/Portal-High-Bitrate-ASUSGO?label=Version&color=00B4D8&style=flat-square" alt="Version" /></a> <img src="https://img.shields.io/badge/Platform-KoolCenter%206%20Platforms%20%7C%20ARMv7%20%26%20ARM64-7209B7?style=flat-square" alt="Platform" /> <img src="https://img.shields.io/badge/License-GPL--3.0-2EC4B6?style=flat-square" alt="License: GPL-3.0" /> <a href="https://space.bilibili.com/7135720"><img src="https://img.shields.io/badge/Bilibili-汤圆__Lyric-FB7299?style=flat-square" alt="Bilibili" /></a></p>

  <p><strong>简体中文</strong> · <a href="https://github.com/Rabbit-Spec/Portal-High-Bitrate-ASUSGO/blob/main/README_EN.md">English</a></p>
</div>

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/Rabbit-Spec/Portal-High-Bitrate-ASUSGO/main/docs/banner-dark.jpg" />
    <source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/Rabbit-Spec/Portal-High-Bitrate-ASUSGO/main/docs/banner-light.jpg" />
    <img src="https://raw.githubusercontent.com/Rabbit-Spec/Portal-High-Bitrate-ASUSGO/main/docs/banner-light.jpg" width="860" alt="PortalHighBitrate Banner" />
  </picture>
</p>

---

## 功能说明

- **路由器原生直跑**：直接在华硕梅林改版或 KoolCenter 官改固件上运行，无需额外配置 NAS、软路由或 Docker 容器。
- **解锁串流码率上限**：突破 PS Portal 默认约 25 Mbps 的局域网串流码率限制，支持 `65 Mbps`、`100 Mbps`、`200 Mbps` 三档码率切换，改善画面模糊与运动色块，无需破解设备或改动硬件。
- **双模式自动适配**：同局域网场景下，握手瞬间通过临时 ARP 接管与 `iptables` / `nftables` 护栏改写码率，协商完成后平滑排空并切回二层硬件直达，日常串流几乎不占路由器 CPU；双层路由、跨 VLAN 或 VPN 回家等跨网段场景下，自动切换三层 `NFQUEUE` 模式（带 `--queue-bypass` 兜底，兼容 `nftables` / `iptables`），仅处理 `UDP/9296` 握手包。
- **在线设备扫描与识别**：直接读取路由器 ARP 表、DHCP 租约、静态分配表及华硕自定义设备别名，并识别 Sony / PlayStation / PS Portal OUI，一键选填 IP，MAC 地址由引擎自动学习记忆。
- **会话感知与复杂网络自愈**：后台自动待命，PS Portal 连接时自动生效、断流后数秒内回落待命；支持多 AP 漫游自动补发 ARP、切回直连后的入向兜底转发与 PS5 地址自动纠偏、网桥 IP 变更自动刷新监听，以及系统防火墙重载后自动补全 `iptables` / `nftables` 护栏规则。
- **状态记忆与干净卸载**：配置保存于软件中心 DBus，重启或覆盖升级自动保留设置并自启；停止或卸载时自动关闭引擎、恢复 ARP 直连并清理临时 `iptables` / `nftables` 规则。

---

## 安装与卸载

### 支持平台与已测机型

| 项目 | 说明 |
| :--- | :--- |
| 支持平台 | `hnd`（博通）、`arm384`（博通旧款）、`mtk`（联发科）、`qca` / `ipq32` / `ipq64`（高通） |
| 架构兼容 | 单包内置 `armv7` 与 `aarch64` 静态二进制，安装时自动匹配当前路由器架构 |
| 已测机型 | **博通**：BN96X、BE88U、BE86U、AX88U、AC88U<br>**高通**：BE6500<br>**MTK**：GS7 |
| 补充说明 | `arm384`（2.6.36 内核）仅支持同局域网二层模式；其他平台若遇硬件加速干扰，可开启「调试日志」导出报告排查 |

### 离线安装

1. 前往 [Releases](https://github.com/Rabbit-Spec/Portal-High-Bitrate-ASUSGO/releases) 下载最新离线包 `portalbitrate.tar.gz`。
2. 打开路由器管理后台，进入 **软件中心 → 离线安装**，上传 `portalbitrate.tar.gz` 完成安装。
3. 卸载时可在软件中心已安装列表直接点击卸载，或通过 SSH 执行 `/koolshare/scripts/uninstall_portalbitrate.sh`。

---

## 使用说明

1. 优先推荐 PS5（或 PS5 Pro）与 PS Portal 处于同一二层局域网（默认网桥 `br0`），并在路由器无线设置中关闭 **AP 隔离 / 客户端隔离**（建议 PS5 使用有线网口连接）。双层路由、跨 VLAN 或 VPN 回家等跨网段拓扑会自动切换三层 `NFQUEUE` 模式（`arm384` 老内核除外，仅支持同网段二层）。
2. 在软件中心打开 **PS Portal 串流码率增强**（支持 `ASUSWRT`、`ROG`、`天选 TS`、`TUF` 四套皮肤及 UI4，右上角支持中英文界面一键切换）。
3. 点击 **「刷新局域网设备」**，从在线设备下拉框选择 **PS5** 与 **PS Portal**（也可手动输入 IP），只需选择或填写 IP，MAC 地址由插件自动识别并记忆。
4. 选择目标码率（`65 Mbps` / `100 Mbps` / `200 Mbps`），点击 **「保存并启动」**，状态变为 **`自动待命中`**（引擎同时设为开机自启）；已有已保存配置且未运行时可直接点击 **「启动服务」**，运行中修改任意配置则可通过 **「保存并应用」** 重载生效。
5. 若 PS Portal 当前已在串流中，断开并重新连接 PS5 后新码率生效；需要停用插件时，直接点击 **「停止服务」**，即自动关闭引擎、取消开机自启并强制恢复直连与清理残留规则。
6. 如遇硬件加速或复杂网络环境导致不生效，可勾选 **「调试日志」** 复现一次连接，再点击 **「导出调试报告」** 获取完整诊断信息排查。

---

## 从源码编译与打包

引擎源码位于 `src/`，通过 `musl` 静态交叉工具链（`aarch64-linux-musl-gcc` 与 `arm-linux-musleabi-gcc`）编译后由官方 `build.py` 打包：

```bash
git clone https://github.com/Rabbit-Spec/Portal-High-Bitrate-ASUSGO.git
cd Portal-High-Bitrate-ASUSGO

# 交叉编译双架构静态二进制并调用 build.py 打包
./scripts-dev/build-musl.sh

# 若 bin/ 已备好二进制，可直接打包六平台通用离线包
python3 build.py

# 或按官方软件中心规范指定单平台打包
python3 build.py --platform hnd
```

<details>
<summary>软件中心（koolshare/rogsoft）上架元数据参考</summary>

`modules.json` 条目：

```json
{
    "module": "portalbitrate",
    "branch": "main",
    "git_source": "https://github.com/Rabbit-Spec/Portal-High-Bitrate-ASUSGO.git"
}
```

平台文件映射规则（`schema: 2`）：

```json
{
  "schema": 2,
  "module": "portalbitrate",
  "common": {
    "include": ["install.sh", "uninstall.sh", "init.d", "scripts", "webs", "res"]
  },
  "platforms": {
    "hnd": {
      "copy": [
        {"from": "bin/portal_engine_arm", "to": "bin/portal_engine_arm", "elf": {"bits": 32, "machine": 40}, "executable": true},
        {"from": "bin/portal_engine_arm64", "to": "bin/portal_engine_arm64", "elf": {"bits": 64, "machine": 183}, "executable": true}
      ]
    }
  }
}
```

</details>

---

## 作者与开源协议

- **作者**：[Rabbit-Spec](https://github.com/Rabbit-Spec)
- **Bilibili**：[汤圆_Lyric](https://space.bilibili.com/7135720)
- **其他平台版本**：[iStoreOS / OpenWrt](https://github.com/Rabbit-Spec/Portal-High-Bitrate-iStoreOS) · [Docker / NAS](https://github.com/Rabbit-Spec/Portal-High-Bitrate-Docker) · [macOS 独立版](https://github.com/Rabbit-Spec/Portal-High-Bitrate-macOS)
- **开源协议**：本项目基于 GPL-3.0 协议开源。
- **协议致谢**：PS Portal 握手阶段码率字段原理受 [atameric/ps5-portal-high-bitrate](https://github.com/atameric/ps5-portal-high-bitrate) 启发；本项目的底层 C 转发引擎与华硕路由器插件均为独立实现，未复用上游代码。
