#!/bin/sh

src=$(CDPATH='' cd "$(dirname "$0")" && pwd)
ks=/koolshare
export PATH="$ks/bin:$PATH"

if [ -f "$ks/scripts/base.sh" ]; then
    . "$ks/scripts/base.sh" >/dev/null 2>&1 || true
fi

log_step() {
    echo "【$(TZ=UTC-8 date '+%Y年%m月%d日 %H:%M:%S' 2>/dev/null || echo 'INFO')】: $1"
}

version="0.0.13"
if [ -f "$src/version" ]; then
    version=$(tr -d ' \r\n' < "$src/version")
fi

[ -x "$ks/bin/dbus" ] || which dbus >/dev/null 2>&1 || { log_step "错误：未找到 dbus 命令"; exit 1; }

PID_FILE="/var/run/syspulse-portal/syspulse_psportal.pid"

stop_existing_engine() {
    if [ -x "$ks/bin/portal_engine" ]; then
        "$ks/bin/portal_engine" --stop >/dev/null 2>&1 || true
    fi
    if [ -f "$PID_FILE" ]; then
        _pid=$(tr -cd '0-9' < "$PID_FILE" 2>/dev/null)
        if [ -n "$_pid" ] && [ "$_pid" -gt 1 ] 2>/dev/null && kill -0 "$_pid" 2>/dev/null; then
            _comm=""
            [ -r "/proc/$_pid/comm" ] && _comm=$(cat "/proc/$_pid/comm" 2>/dev/null)
            case "$_comm" in
                portal_engine*)
                    kill -TERM "$_pid" 2>/dev/null || true
                    sleep 1
                    kill -0 "$_pid" 2>/dev/null && kill -KILL "$_pid" 2>/dev/null || true
                    ;;
            esac
        fi
        rm -f "$PID_FILE"
    fi
    killall portal_engine >/dev/null 2>&1 || true
}

chmod 0755 "$src/bin/"* 2>/dev/null || true

arch=$(uname -m 2>/dev/null || echo "unknown")
chosen_bin=""
chosen_label=""

if [ "$arch" = "aarch64" ] && [ -x "$src/bin/portal_engine_arm64" ] && "$src/bin/portal_engine_arm64" --check-privilege >/dev/null 2>&1; then
    chosen_bin="$src/bin/portal_engine_arm64"
    chosen_label="aarch64"
elif [ -x "$src/bin/portal_engine_arm" ] && "$src/bin/portal_engine_arm" --check-privilege >/dev/null 2>&1; then
    chosen_bin="$src/bin/portal_engine_arm"
    chosen_label="arm32"
elif [ "$arch" = "aarch64" ] && [ -f "$src/bin/portal_engine_arm64" ]; then
    chosen_bin="$src/bin/portal_engine_arm64"
    chosen_label="aarch64(fallback)"
elif [ -f "$src/bin/portal_engine_arm" ]; then
    chosen_bin="$src/bin/portal_engine_arm"
    chosen_label="arm32(fallback)"
fi

if [ -z "$chosen_bin" ]; then
    log_step "错误：未找到适配当前架构 ($arch) 的 portal_engine 二进制文件"
    exit 1
fi

mkdir -p "$ks/bin" "$ks/scripts" "$ks/init.d" "$ks/webs" "$ks/res" /var/run/portalbitrate /tmp/upload /var/run/syspulse-portal || {
    log_step "错误：创建插件目录失败"
    exit 1
}

# 升级安装前先平滑停止旧引擎，并使用临时文件原子替换二进制，避免失败时丢失旧文件或 ETXTBSY
stop_existing_engine

if ! cp -fp "$chosen_bin" "$ks/bin/portal_engine.new" || ! chmod 0755 "$ks/bin/portal_engine.new" || ! mv -f "$ks/bin/portal_engine.new" "$ks/bin/portal_engine"; then
    rm -f "$ks/bin/portal_engine.new"
    log_step "错误：复制 portal_engine ($chosen_label) 失败"
    exit 1
fi
log_step "已安装引擎二进制 ($chosen_label, arch=$arch)"

cp -f "$src/scripts/portalbitrate_config.sh" "$ks/scripts/" && \
cp -f "$src/scripts/portalbitrate_status.sh" "$ks/scripts/" && \
cp -f "$src/uninstall.sh" "$ks/scripts/uninstall_portalbitrate.sh" && \
cp -f "$src/init.d/S99portalbitrate.sh" "$ks/init.d/S99portalbitrate.sh" && \
chmod 0755 \
    "$ks/scripts/portalbitrate_config.sh" \
    "$ks/scripts/portalbitrate_status.sh" \
    "$ks/scripts/uninstall_portalbitrate.sh" \
    "$ks/init.d/S99portalbitrate.sh" || {
    log_step "错误：安装插件脚本失败"
    exit 1
}

ln -sf /koolshare/scripts/portalbitrate_config.sh "$ks/init.d/N99portalbitrate.sh" || {
    log_step "错误：创建防火墙钩子软链失败"
    exit 1
}

ln -sf /koolshare/scripts/portalbitrate_config.sh "$ks/init.d/V99portalbitrate.sh" || {
    log_step "错误：创建开机服务钩子软链失败"
    exit 1
}

cp -f "$src/webs/Module_portalbitrate.asp" "$ks/webs/" && \
cp -f "$src/res/icon-portalbitrate.png" "$ks/res/" && \
chmod 0644 "$ks/webs/Module_portalbitrate.asp" "$ks/res/icon-portalbitrate.png" || {
    log_step "错误：安装网页或图标文件失败"
    exit 1
}

# 仅在首次安装或字段缺失时写入默认配置
[ -z "$(dbus get portalbitrate_enable 2>/dev/null)" ] && dbus set portalbitrate_enable=0
[ -z "$(dbus get portalbitrate_iface 2>/dev/null)" ] && dbus set portalbitrate_iface=br0
[ -z "$(dbus get portalbitrate_bitrate 2>/dev/null)" ] && dbus set portalbitrate_bitrate=100M
dbus set portalbitrate_mode=direct
[ -z "$(dbus get portalbitrate_debug 2>/dev/null)" ] && dbus set portalbitrate_debug=0

dbus set softcenter_module_portalbitrate_name=portalbitrate && \
dbus set softcenter_module_portalbitrate_title="PS Portal 串流码率增强" && \
dbus set softcenter_module_portalbitrate_description="解锁 PS Portal 局域网串流码率上限（65 / 100 / 200 Mbps）" && \
dbus set "softcenter_module_portalbitrate_version=$version" && \
dbus set softcenter_module_portalbitrate_install=1 || {
    log_step "错误：写入软件中心 dbus 元数据失败"
    exit 1
}

if [ "$(dbus get portalbitrate_enable 2>/dev/null)" = "1" ]; then
    "$ks/scripts/portalbitrate_config.sh" start </dev/null >/dev/null 2>&1 || true
fi

sync
log_step "PS Portal 串流码率增强 v$version 安装完成！"
exit 0
