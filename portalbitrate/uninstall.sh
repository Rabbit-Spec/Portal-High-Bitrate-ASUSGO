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

if [ -x "$ks/bin/portal_engine" ]; then
    "$ks/bin/portal_engine" --stop >/dev/null 2>&1 || true
    set -- --restore --interface "$iface"
    [ -n "$ps5_ip" ] && set -- "$@" --ps5 "$ps5_ip"
    [ -n "$portal_ip" ] && set -- "$@" --portal "$portal_ip"
    "$ks/bin/portal_engine" "$@" >/dev/null 2>&1 || true
fi
killall portal_engine >/dev/null 2>&1 || true

rm -f \
    "$ks/bin/portal_engine" \
    "$ks/scripts/portalbitrate_config.sh" \
    "$ks/scripts/portalbitrate_status.sh" \
    "$ks/init.d/S99portalbitrate.sh" \
    "$ks/init.d/N99portalbitrate.sh" \
    "$ks/webs/Module_portalbitrate.asp" \
    "$ks/res/icon-portalbitrate.png" \
    /tmp/upload/portalbitrate_status.json \
    /tmp/upload/portalbitrate_devices.json \
    /tmp/upload/portalbitrate_diag.txt

rm -rf /tmp/portalbitrate /var/run/syspulse-portal

for field in name title description version install; do
    dbus remove "softcenter_module_portalbitrate_$field"
done
for cfg in enable iface ps5_ip ps5_mac portal_ip portal_mac bitrate mode debug lang; do
    dbus remove "portalbitrate_$cfg"
done

rm -f "$ks/scripts/uninstall_portalbitrate.sh"
