# PortalHighBitrate (`portalbitrate`)

适用于华硕梅林改版与 KoolCenter 官改固件软件中心的路由器原生插件，基于 [Rabbit-Spec/Portal-High-Bitrate-Docker](https://github.com/Rabbit-Spec/Portal-High-Bitrate-Docker) 的 C 引擎移植改造。

- 在路由器主网桥本地接管 PS Portal 与 PS5 握手报文，解除局域网串流约 15 Mbps 码率上限（支持 `65` / `100` / `200 Mbps`）。
- 默认直连模式仅在握手瞬间介入，串流全程走交换机与 Wi-Fi 硬件直达，不占用路由器 CPU。

## 支持平台与已验证环境

| 项目 | 说明 |
| --- | --- |
| 目标平台 | `hnd`（博通 ARMv7 32 位与 ARMv8 AArch64） |
| 二进制规格 | 双架构 `musl` 静态链接（`portal_engine_arm` + `portal_engine_arm64`），零动态库依赖 |
| 实测机型与固件 | 华硕 GT-BN96X（BCM96813，`3.0.0.6.102_42033` + KoolCenter `hnd` v1.9.66） |
| 开源协议 | GPL-3.0 |

## 安装与卸载

1. 从 Releases 下载离线安装包 `portalbitrate.tar.gz`，进入路由器 **软件中心 → 离线安装** 上传安装。
2. 在已安装列表打开 **PortalHighBitrate**，从在线设备下拉框选择 PS5 与 PS Portal（支持 MAC 绑定与手动填写），选择目标码率与运行模式后点击 **保存并应用**。
3. 升级安装会自动保留现有 `portalbitrate_*` DBus 配置并平滑重启引擎；在软件中心点击卸载或执行 `/koolshare/scripts/uninstall_portalbitrate.sh` 会自动恢复 ARP 直连、清理 `iptables` 护栏规则并移除全部插件文件与 DBus 键值。

## 本地编译与打包

引擎源码位于 `src/`（相对上游仅增补 `--status-file`、`--log-file`、`SIGUSR1` 防火墙重载后规则自愈与运行目录自建），通过 `musl` 静态交叉工具链（`aarch64-linux-musl-gcc` 与 `arm-linux-musleabi-gcc`）编译后由官方 `build.py` 打包：

```sh
./scripts-dev/build-musl.sh
# 或仅重新打包本地已编译好的产物：
python3 build.py --platform hnd
```

## 上架 `koolshare/rogsoft` 参考信息

### `modules.json` 条目

```json
{
    "module": "portalbitrate",
    "branch": "main",
    "git_source": "https://github.com/Rabbit-Spec/Portal-High-Bitrate-ASUSGO.git"
}
```

### 平台文件映射规则（`schema: 2`）

`hnd` 平台内含双架构静态二进制，安装时由 `portalbitrate/install.sh` 根据 `uname -m` 与 `--check-privilege` 实测二选一安装至 `/koolshare/bin/portal_engine`：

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
        {"from": "bin-hnd/portal_engine_arm", "to": "bin/portal_engine_arm", "elf": {"bits": 32, "machine": 40}, "executable": true},
        {"from": "bin-hnd/portal_engine_arm64", "to": "bin/portal_engine_arm64", "elf": {"bits": 64, "machine": 183}, "executable": true}
      ]
    }
  }
}
```
