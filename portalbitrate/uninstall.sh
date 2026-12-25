#!/bin/sh

ks=/koolshare
export PATH="$ks/bin:$PATH"

if [ -f "$ks/scripts/base.sh" ]; then
    . "$ks/scripts/base.sh" >/dev/null 2>&1 || true
fi

iface=$(dbus get portalbitrate_iface)
ps5_ip=$(dbus get portalbitrate_ps5_ip)
portal_ip=$(dbus get portalbitrate_portal_ip)
[ -n "$iface" ] || iface="br0"

PID_FILE="/var/run/syspulse-portal/syspulse_psportal.pid"

if [ -x "$ks/bin/portal_engine" ]; then
    "$ks/bin/portal_engine" --stop >/dev/null 2>&1 || true
    set -- --restore --interface "$iface"
    [ -n "$ps5_ip" ] && set -- "$@" --ps5 "$ps5_ip"
    [ -n "$portal_ip" ] && set -- "$@" --portal "$portal_ip"
    "$ks/bin/portal_engine" "$@" >/dev/null 2>&1 || true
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
fi
killall portal_engine >/dev/null 2>&1 || true

rm -f \
    "$ks/bin/portal_engine" \
    "$ks/bin/portal_engine.new" \
    "$ks/scripts/portalbitrate_config.sh" \
    "$ks/scripts/portalbitrate_status.sh" \
    "$ks/init.d/S99portalbitrate.sh" \
    "$ks/init.d/N99portalbitrate.sh" \
    "$ks/init.d/V99portalbitrate.sh" \
    "$ks/webs/Module_portalbitrate.asp" \
    "$ks/res/icon-portalbitrate.png" \
    /tmp/upload/portalbitrate_status.json \
    /tmp/upload/portalbitrate_devices.json \
    /tmp/upload/portalbitrate_diag.txt

rm -rf /var/run/portalbitrate /var/run/syspulse-portal /tmp/portalbitrate

for field in name title description version install md5; do
    dbus remove "softcenter_module_portalbitrate_$field"
done
for cfg in enable iface ps5_ip ps5_mac portal_ip portal_mac bitrate mode debug lang verified_ps5 verified_portal; do
    dbus remove "portalbitrate_$cfg"
done

rm -f "$ks/scripts/uninstall_portalbitrate.sh"
sync
