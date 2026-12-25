#!/bin/sh

export KSROOT=/koolshare
export PATH="$KSROOT/bin:$PATH"
[ -f "$KSROOT/scripts/base.sh" ] && . "$KSROOT/scripts/base.sh"

ENGINE_BIN="$KSROOT/bin/portal_engine"
PID_FILE="/var/run/syspulse-portal/syspulse_psportal.pid"
STATE_DIR="/var/run/portalbitrate"
STATUS_FILE="$STATE_DIR/status.json"
DIAG_STATUS_FILE="$STATE_DIR/status.diag.json"
LOG_FILE="$STATE_DIR/engine.log"
DIAG_FILE="$STATE_DIR/diag_env.log"
DIAG_EXPORT_FILE="/tmp/upload/portalbitrate_diag.txt"
DIAG_TEMP_MARK="$STATE_DIR/.diag_temp_run"
DIAG_CTRL_FILE="/tmp/upload/portalbitrate_diag_ctrl.json"
LOCK_DIR="$STATE_DIR/.start.lock"
BOOT_LOCK_DIR="$STATE_DIR/.boot.lock"

HTTP_ID=""
ACTION="${1:-}"
case "$1" in
    ''|*[!0-9]*)
        ;;
    *)
        if [ "${#1}" -le 8 ] && [ -n "${2:-}" ]; then
            HTTP_ID="$1"
            ACTION="$2"
        fi
        ;;
esac
if [ -z "$HTTP_ID" ]; then
    case "${0##*/}" in
        N99*) ACTION="start_nat" ;;
        V99*|S99*)
            case "$ACTION" in
                stop|restart|start_nat|restore) ;;
                *) ACTION="boot_start" ;;
            esac
            ;;
    esac
fi

reply_http() {
    if [ -n "$HTTP_ID" ]; then
        ID="$HTTP_ID"
        http_response "$1"
    fi
}

is_valid_iface() {
    case "$1" in
        ''|*[!a-zA-Z0-9._-]*) return 1 ;;
    esac
    [ "${#1}" -le 15 ] || return 1
    [ -d "/sys/class/net/$1" ] || return 1
    return 0
}

is_valid_ipv4() {
    [ -n "$1" ] || return 1
    printf '%s\n' "$1" | awk -F. '
        BEGIN { ok = 0 }
        NR == 1 && NF == 4 {
            ok = 1
            for (i = 1; i <= 4; i++) {
                if ($i !~ /^[0-9]+$/ || $i + 0 < 0 || $i + 0 > 255) { ok = 0; break }
            }
            if (ok) {
                a = $1 + 0; b = $2 + 0
                if (a == 0 || a == 127 || a >= 224) ok = 0
                if (a == 169 && b == 254) ok = 0
            }
        }
        NR > 1 { ok = 0 }
        END { exit (ok ? 0 : 1) }
    '
}

normalize_mac() {
    echo "$1" | tr 'A-F-' 'a-f:' | awk '
        /^[0-9a-f][0-9a-f]:[0-9a-f][0-9a-f]:[0-9a-f][0-9a-f]:[0-9a-f][0-9a-f]:[0-9a-f][0-9a-f]:[0-9a-f][0-9a-f]$/ { print $0; exit 0 }
        { exit 1 }
    '
}

get_alive_pid() {
    [ -f "$PID_FILE" ] || return 1
    pid=$(tr -cd '0-9' < "$PID_FILE" 2>/dev/null)
    [ -n "$pid" ] && [ "$pid" -gt 1 ] 2>/dev/null || return 1
    kill -0 "$pid" 2>/dev/null || return 1
    if [ -r "/proc/$pid/comm" ]; then
        comm=$(cat "/proc/$pid/comm" 2>/dev/null)
        case "$comm" in
            portal_engine*) ;;
            *) return 1 ;;
        esac
    fi
    echo "$pid"
    return 0
}

has_cmd() {
    which "$1" >/dev/null 2>&1
}

nv_get() {
    if has_cmd nvram; then
        nvram get "$1" 2>/dev/null | tr -d '\r\000' || true
    fi
}

db_get() {
    if has_cmd dbus; then
        dbus get "$1" 2>/dev/null | tr -d '\r\000' || true
    fi
}

read_proc_val() {
    if [ -r "$1" ]; then
        tr -d '\r\n\000' < "$1" 2>/dev/null || true
    fi
}

release_lock() {
    [ -d "$LOCK_DIR" ] || return 0
    _lpid=$(tr -cd '0-9' < "$LOCK_DIR/pid" 2>/dev/null || true)
    if [ "$_lpid" = "$$" ]; then
        rm -rf "$LOCK_DIR" 2>/dev/null || true
    fi
}

release_boot_lock() {
    [ -d "$BOOT_LOCK_DIR" ] || return 0
    _bpid=$(tr -cd '0-9' < "$BOOT_LOCK_DIR/pid" 2>/dev/null || true)
    if [ "$_bpid" = "$$" ]; then
        rm -rf "$BOOT_LOCK_DIR" 2>/dev/null || true
    fi
}

acquire_lock() {
    mkdir -p "$STATE_DIR"
    _waited=0
    _nopid=0
    while ! mkdir "$LOCK_DIR" 2>/dev/null; do
        if [ -f "$LOCK_DIR/pid" ]; then
            _nopid=0
            _lpid=$(tr -cd '0-9' < "$LOCK_DIR/pid" 2>/dev/null || true)
            if [ -z "$_lpid" ] || ! kill -0 "$_lpid" 2>/dev/null; then
                rm -rf "$LOCK_DIR" 2>/dev/null || true
                continue
            fi
        else
            _nopid=$((_nopid + 1))
            if [ "$_nopid" -ge 2 ]; then
                rm -rf "$LOCK_DIR" 2>/dev/null || true
                continue
            fi
        fi
        _waited=$((_waited + 1))
        if [ "$_waited" -ge 8 ]; then
            rm -rf "$LOCK_DIR" 2>/dev/null || true
            mkdir "$LOCK_DIR" 2>/dev/null && break
            return 1
        fi
        sleep 1
    done
    printf '%s\n' "$$" > "$LOCK_DIR/pid" 2>/dev/null || true
    trap 'release_lock; release_boot_lock' EXIT INT TERM
    return 0
}

iface_has_ipv4() {
    is_valid_iface "$1" || return 1
    _ip4=""
    if has_cmd ip; then
        _ip4=$(ip -4 addr show dev "$1" 2>/dev/null | awk '/inet /{print $2; exit}' | cut -d/ -f1)
    fi
    if [ -z "$_ip4" ] && has_cmd ifconfig; then
        _ip4=$(ifconfig "$1" 2>/dev/null | awk '/inet /{for(i=1;i<=NF;i++){if($i=="inet"){v=$(i+1); sub(/^addr:/,"",v); print v; exit}}}')
    fi
    is_valid_ipv4 "$_ip4"
}

spawn_boot_wait() {
    if get_alive_pid >/dev/null 2>&1; then
        return 0
    fi
    if [ "$(db_get portalbitrate_enable)" = "0" ]; then
        return 0
    fi
    # 独立拉起后台等待进程，避免 subshell 沿用父进程 $$ 破坏锁与异步退出
    "$KSROOT/scripts/portalbitrate_config.sh" boot_wait </dev/null >/dev/null 2>&1 &
}

collect_debug_env() {
    mkdir -p "$STATE_DIR"

    _iface=$(db_get portalbitrate_iface)
    [ -n "$_iface" ] || _iface="br0"
    _bitrate=$(db_get portalbitrate_bitrate)
    _mode=$(db_get portalbitrate_mode)
    _debug=$(db_get portalbitrate_debug)
    _ps5_ip=$(db_get portalbitrate_ps5_ip)
    _portal_ip=$(db_get portalbitrate_portal_ip)
    _ps5_mac=$(db_get portalbitrate_ps5_mac)
    _portal_mac=$(db_get portalbitrate_portal_mac)

    _dt_model=""
    [ -r /proc/device-tree/model ] && _dt_model=$(tr -d '\000\r\n' < /proc/device-tree/model 2>/dev/null || true)
    _ks_valid=""
    [ -r "$KSROOT/.valid" ] && _ks_valid=$(tr -d '\r\n' < "$KSROOT/.valid" 2>/dev/null || true)

    {
        echo "=== Timestamp & System ==="
        echo "time: $(TZ=UTC-8 date '+%Y-%m-%d %H:%M:%S UTC+8' 2>/dev/null || date 2>/dev/null || echo unknown)"
        echo "uptime: $(uptime 2>/dev/null || true)"
        echo "uname: $(uname -a 2>/dev/null || true)"
        echo "device_tree_model: ${_dt_model:-N/A}"

        echo ""
        echo "=== ASUSWRT NVRAM Whitelist ==="
        for _k in \
            productid odmpid model firmver buildno extendno \
            sw_mode sc_skin ntp_ready lan_proto lan_stp lan_ifname lan_ifnames br0_ifnames \
            fc_disable ctf_disable ctf_fa_mode runner_disable \
            wl0_ap_isolate wl1_ap_isolate wl2_ap_isolate wl3_ap_isolate \
            wl0_mode wl1_mode wl2_mode wl3_mode; do
            echo "$_k=$(nv_get "$_k")"
        done

        echo ""
        echo "=== SoftCenter & Plugin Config ==="
        echo "softcenter_arch=$(db_get softcenter_arch)"
        echo "softcenter_version=$(db_get softcenter_version)"
        echo "softcenter_module_portalbitrate_version=$(db_get softcenter_module_portalbitrate_version)"
        echo "koolshare_valid=$_ks_valid"
        echo "portalbitrate_enable=$(db_get portalbitrate_enable)"
        echo "portalbitrate_iface=$_iface"
        echo "portalbitrate_bitrate=$_bitrate"
        echo "portalbitrate_mode=$_mode"
        echo "portalbitrate_debug=$_debug"
        echo "portalbitrate_ps5_ip=$_ps5_ip"
        echo "portalbitrate_ps5_mac=$_ps5_mac"
        echo "portalbitrate_portal_ip=$_portal_ip"
        echo "portalbitrate_portal_mac=$_portal_mac"

        echo ""
        echo "=== Interfaces & Bridge ==="
        if has_cmd ip; then
            ip -br addr 2>/dev/null | awk -v tgt="$_iface" '($1 == tgt || $1 ~ /^br/) { print }' || true
        elif has_cmd ifconfig && is_valid_iface "$_iface"; then
            ifconfig "$_iface" 2>/dev/null || true
        fi
        if has_cmd brctl; then
            echo "--- brctl show ---"
            brctl show 2>/dev/null || true
        fi
        if is_valid_iface "$_iface" && [ -d "/sys/class/net/$_iface" ]; then
            _mtu=$(read_proc_val "/sys/class/net/$_iface/mtu")
            _oper=$(read_proc_val "/sys/class/net/$_iface/operstate")
            _carrier=$(read_proc_val "/sys/class/net/$_iface/carrier")
            echo "--- sysfs $_iface (mtu=${_mtu:-?} operstate=${_oper:-?} carrier=${_carrier:-?}) ---"
            if [ -d "/sys/class/net/$_iface/brif" ]; then
                for _p in "/sys/class/net/$_iface/brif"/*; do
                    [ -e "$_p" ] || continue
                    _pn=${_p##*/}
                    _po=$(read_proc_val "/sys/class/net/$_pn/operstate")
                    _pc=$(read_proc_val "/sys/class/net/$_pn/carrier")
                    echo "brif: $_pn operstate=${_po:-?} carrier=${_pc:-?}"
                done
            fi
        fi

        echo ""
        echo "=== Kernel Forwarding & Target Neighbors ==="
        for _pf in \
            /proc/sys/net/ipv4/ip_forward \
            /proc/sys/net/bridge/bridge-nf-call-iptables \
            /proc/sys/net/bridge/bridge-nf-call-ip6tables \
            /proc/sys/net/bridge/bridge-nf-call-arptables; do
            if [ -r "$_pf" ]; then
                echo "$_pf=$(read_proc_val "$_pf")"
            else
                echo "$_pf=N/A"
            fi
        done
        if is_valid_ipv4 "$_ps5_ip" || is_valid_ipv4 "$_portal_ip"; then
            if has_cmd ip; then
                echo "--- ip neigh (filtered) ---"
                ip neigh show 2>/dev/null | awk -v ip1="$_ps5_ip" -v ip2="$_portal_ip" '($1 == ip1 || $1 == ip2) { print }' || true
            fi
            if [ -r /proc/net/arp ]; then
                echo "--- /proc/net/arp (filtered) ---"
                awk -v ip1="$_ps5_ip" -v ip2="$_portal_ip" 'NR == 1 || $1 == ip1 || $1 == ip2 { print }' /proc/net/arp 2>/dev/null || true
            fi
        else
            echo "target_neighbors: ps5_ip/portal_ip not configured"
        fi

        echo ""
        echo "=== Hardware Offload & Kernel Modules ==="
        if has_cmd fc; then
            echo "--- fc status (top 20) ---"
            fc status 2>/dev/null | head -n 20 || true
        fi
        if [ -r /sys/kernel/debug/hnat/hnat_version ]; then
            echo "hnat_version: $(head -n 5 /sys/kernel/debug/hnat/hnat_version 2>/dev/null || true)"
        fi
        if [ -d /sys/kernel/debug/hnat ]; then
            echo "--- hnat dir ---"
            ls /sys/kernel/debug/hnat 2>/dev/null || true
        fi
        if [ -r /sys/kernel/debug/hnat/hnat_setting ]; then
            echo "--- hnat_setting (top 30) ---"
            head -n 30 /sys/kernel/debug/hnat/hnat_setting 2>/dev/null || true
        fi
        if has_cmd ip; then
            echo "--- ip route (top 30) ---"
            ip route show 2>/dev/null | head -n 30 || true
        fi
        if has_cmd lsmod; then
            echo "--- lsmod (filtered) ---"
            lsmod 2>/dev/null | grep -E 'sfe|nss|ecm|hnat|mtk_ppe|fc|fcache|ctf|ebtable|br_netfilter|bridge|nfqueue|nfnetlink' || true
        fi

        echo ""
        echo "=== Proxy Flags & Firewall Summary ==="
        for _dk in ss_basic_enable ss_basic_mode merlinclash_enable clash_enable shellcrash_enable; do
            echo "$_dk=$(db_get "$_dk")"
        done
        if has_cmd iptables-save; then
            echo "--- iptables-save (portalbitrate summary, max 60 lines) ---"
            iptables-save 2>/dev/null | grep -E '^\*|SYSPULSE_PORTAL|portal|'"$_iface" | grep -vE 'SHADOWSOCKS|FANCYSS|MERLINCLASH|CLASH' | head -n 60 || true
        fi
        if has_cmd ebtables; then
            echo "--- ebtables -L (max 40 lines) ---"
            ebtables -L 2>/dev/null | head -n 40 || true
        fi
    } > "${DIAG_FILE}.tmp" 2>/dev/null && mv -f "${DIAG_FILE}.tmp" "$DIAG_FILE"
}

append_debug_summary_to_log() {
    mkdir -p "$STATE_DIR"
    _ts=$(TZ=UTC-8 date '+%Y-%m-%d %H:%M:%S' 2>/dev/null || echo "INFO")
    _prod=$(nv_get productid)
    [ -n "$_prod" ] || _prod=$(nv_get odmpid)
    _fw="$(nv_get firmver)_$(nv_get buildno)$(nv_get extendno)"
    _arch=$(uname -m 2>/dev/null || echo "?")
    _valid=""
    [ -r "$KSROOT/.valid" ] && _valid=$(tr -d '\r\n' < "$KSROOT/.valid" 2>/dev/null || true)
    _krel=$(uname -r 2>/dev/null || echo "?")

    _iface=$(db_get portalbitrate_iface)
    [ -n "$_iface" ] || _iface="br0"
    _mtu=$(read_proc_val "/sys/class/net/$_iface/mtu")
    _br_members=""
    if is_valid_iface "$_iface" && [ -d "/sys/class/net/$_iface/brif" ]; then
        for _p in "/sys/class/net/$_iface/brif"/*; do
            [ -e "$_p" ] || continue
            _br_members="${_br_members:+${_br_members},}${_p##*/}"
        done
    fi
    _sw=$(nv_get sw_mode)
    _apiso="$(nv_get wl0_ap_isolate)/$(nv_get wl1_ap_isolate)/$(nv_get wl2_ap_isolate)"
    _bnf=$(read_proc_val /proc/sys/net/bridge/bridge-nf-call-iptables)

    _fc_dis=$(nv_get fc_disable)
    _ctf_dis=$(nv_get ctf_disable)
    _hnat="no"
    [ -r /sys/kernel/debug/hnat/hnat_version ] && _hnat="yes"
    _mods=""
    if has_cmd lsmod; then
        _mods=$(lsmod 2>/dev/null | awk '/sfe|nss|ecm|hnat|mtk_ppe|fcache|ctf|br_netfilter/ { printf "%s%s", (n++?",":""), $1 }' || true)
    fi
    _ss=$(db_get ss_basic_enable)
    _mc=$(db_get merlinclash_enable)
    _cl=$(db_get clash_enable)
    _sc=$(db_get shellcrash_enable)

    {
        printf '[%s] [诊断] 机型=%s 固件=%s 架构=%s(%s) 内核=%s\n' \
            "$_ts" "${_prod:-?}" "$_fw" "$_arch" "${_valid:-?}" "$_krel"
        printf '[%s] [诊断] 网桥=%s(mtu=%s,成员=%s) sw_mode=%s ap_isolate=%s bridge_nf=%s\n' \
            "$_ts" "$_iface" "${_mtu:-?}" "${_br_members:-none}" "${_sw:-?}" "$_apiso" "${_bnf:-N/A}"
        printf '[%s] [诊断] 加速(fc_dis=%s,ctf_dis=%s,hnat=%s,mod=%s) 代理(ss=%s,mc=%s,clash=%s,sc=%s)\n' \
            "$_ts" "${_fc_dis:-?}" "${_ctf_dis:-?}" "$_hnat" "${_mods:-none}" "${_ss:-0}" "${_mc:-0}" "${_cl:-0}" "${_sc:-0}"
    } >> "$LOG_FILE" 2>/dev/null || true
}

export_diag_report() {
    mkdir -p "$STATE_DIR" /tmp/upload
    collect_debug_env

    _alive_pid=$(get_alive_pid 2>/dev/null || echo 0)
    {
        echo "=== [1/3] ASUSWRT Environment Snapshot ==="
        if [ -r "$DIAG_FILE" ]; then
            cat "$DIAG_FILE"
        else
            echo "(diag_env.log not generated)"
        fi

        echo ""
        echo "=== [2/3] Engine Runtime Status ==="
        echo "alive_pid: $_alive_pid"
        if [ -r "$STATUS_FILE" ]; then
            cat "$STATUS_FILE"
        else
            echo "(status.json not found)"
        fi
        if [ -r "$DIAG_STATUS_FILE" ]; then
            echo "--- status.diag.json ---"
            cat "$DIAG_STATUS_FILE"
        fi

        echo ""
        echo "=== [3/3] Engine Log (last 500 lines) ==="
        if [ -r "$LOG_FILE" ]; then
            tail -n 500 "$LOG_FILE"
        else
            echo "(engine.log not found)"
        fi
    } > "${DIAG_EXPORT_FILE}.tmp" 2>/dev/null && mv -f "${DIAG_EXPORT_FILE}.tmp" "$DIAG_EXPORT_FILE"
}

json_clean() {
    printf '%s' "$1" | tr -d '\r\n"\\'
}

write_stopped_status() {
    mkdir -p "$STATE_DIR"
    printf '{"pid":0,"state":"stopped","detail":"已停止","iface":"%s","mode":"direct","bitrate":"%s","ps5_ip":"%s","ps5_mac":"%s","portal_ip":"%s","portal_mac":"%s","guard":"none","updated":%s}\n' \
        "$(json_clean "$1")" "$(json_clean "$2")" "$(json_clean "$3")" "$(json_clean "$4")" "$(json_clean "$5")" "$(json_clean "$6")" "$(date +%s 2>/dev/null || echo 0)" > "${STATUS_FILE}.tmp.$$"
    mv -f "${STATUS_FILE}.tmp.$$" "$STATUS_FILE"
}

write_stopped_from_dbus() {
    _iface=$(dbus get portalbitrate_iface)
    _bitrate=$(dbus get portalbitrate_bitrate)
    _ps5_ip=$(dbus get portalbitrate_ps5_ip)
    _ps5_mac=$(dbus get portalbitrate_ps5_mac)
    _portal_ip=$(dbus get portalbitrate_portal_ip)
    _portal_mac=$(dbus get portalbitrate_portal_mac)
    write_stopped_status "${_iface:-br0}" "${_bitrate:-100M}" "$_ps5_ip" "$_ps5_mac" "$_portal_ip" "$_portal_mac"
}

stop_engine() {
    if [ -x "$ENGINE_BIN" ]; then
        "$ENGINE_BIN" --stop >/dev/null 2>&1 || true
    fi
    pid=$(get_alive_pid 2>/dev/null || true)
    if [ -n "$pid" ]; then
        kill -TERM "$pid" 2>/dev/null || true
        sleep 1
        kill -0 "$pid" 2>/dev/null && kill -KILL "$pid" 2>/dev/null || true
    fi
    rm -f "$PID_FILE"
}

heal_dhcp_drift_ip() {
    _h_role="$1"
    _h_ip="$2"
    _h_mac="$3"
    _h_other_ip="$4"

    [ -n "$_h_mac" ] || return 1
    [ -r /var/lib/misc/dnsmasq.leases ] || return 1
    _arp_path="/dev/null"
    [ -r /proc/net/arp ] && _arp_path="/proc/net/arp"

    _new_ip=$(awk \
        -v ip="$_h_ip" -v mac="$_h_mac" -v other="$_h_other_ip" '
        FILENAME ~ /\/proc\/net\/arp$/ {
            if (FNR == 1 || NF < 6) next
            if ($1 == ip) {
                fl = tolower($3); am = tolower($4)
                if (fl ~ /^0x[0-9a-f]*[2367abef]$/ && am == mac) {
                    arp_ok = 1
                }
            }
            next
        }
        FILENAME ~ /dnsmasq\.leases$/ {
            if (NF >= 3) {
                lm = tolower($2); gsub(/-/, ":", lm)
                li = $3
                if (li == ip && lm == mac) lease_ok = 1
                if (lm == mac && li ~ /^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+$/) {
                    if (!(li in seen_cand)) {
                        seen_cand[li] = 1
                        cand_cnt++
                        cand_ip = li
                    }
                }
            }
            next
        }
        END {
            if (arp_ok || lease_ok) exit 1
            if (cand_cnt == 1 && cand_ip != "" && cand_ip != ip && cand_ip != other) {
                print cand_ip
                exit 0
            }
            exit 1
        }
    ' "$_arp_path" /var/lib/misc/dnsmasq.leases 2>/dev/null || true)

    if [ -n "$_new_ip" ] && is_valid_ipv4 "$_new_ip" && [ "$_new_ip" != "$_h_other_ip" ]; then
        dbus set "portalbitrate_${_h_role}_ip=$_new_ip" >/dev/null 2>&1 || true
        _ts=$(TZ=UTC-8 date '+%m-%d %H:%M:%S' 2>/dev/null || echo "00-00 00:00:00")
        _rlabel="Portal"
        [ "$_h_role" = "ps5" ] && _rlabel="PS5"
        printf '[%s] [设备] %s IP 已更新: %s -> %s\n' "$_ts" "$_rlabel" "$_h_ip" "$_new_ip" >> "$LOG_FILE" 2>/dev/null || true
        echo "$_new_ip"
        return 0
    fi
    return 1
}

write_diag_ctrl() {
    mkdir -p /tmp/upload
    _tmp="${DIAG_CTRL_FILE}.tmp.$$"
    printf '%s\n' "$1" > "$_tmp"
    mv -f "$_tmp" "$DIAG_CTRL_FILE"
}

is_engine_streaming_now() {
    get_alive_pid >/dev/null 2>&1 || return 1
    if [ -r "$STATUS_FILE" ]; then
        _st=$(awk '{ if (match($0, /"state":"[^"]*"/)) { print substr($0, RSTART + 9, RLENGTH - 10); exit } }' "$STATUS_FILE" 2>/dev/null || true)
        [ "$_st" = "streaming" ] && return 0
    fi
    return 1
}

is_diag_session_connected() {
    get_alive_pid >/dev/null 2>&1 || return 1
    _st=""
    if [ -r "$STATUS_FILE" ]; then
        _st=$(awk '{ if (match($0, /"state":"[^"]*"/)) { print substr($0, RSTART + 9, RLENGTH - 10); exit } }' "$STATUS_FILE" 2>/dev/null || true)
        [ "$_st" = "streaming" ] && return 0
    fi
    if [ -r "$DIAG_STATUS_FILE" ]; then
        _dts=$(awk '{ if (match($0, /"ts":[0-9]+/)) { print substr($0, RSTART + 5, RLENGTH - 5); exit } }' "$DIAG_STATUS_FILE" 2>/dev/null || echo 0)
        _min_ts="${1:-0}"
        case "$_dts" in ''|*[!0-9]*) _dts=0 ;; esac
        case "$_min_ts" in ''|*[!0-9]*) _min_ts=0 ;; esac
        if [ "$_dts" -ge "$_min_ts" ] 2>/dev/null; then
            _dres=$(awk '{ if (match($0, /"result":"[^"]*"/)) { print substr($0, RSTART + 10, RLENGTH - 11); exit } }' "$DIAG_STATUS_FILE" 2>/dev/null || true)
            _dph=$(awk '{ if (match($0, /"phase":"[^"]*"/)) { print substr($0, RSTART + 9, RLENGTH - 10); exit } }' "$DIAG_STATUS_FILE" 2>/dev/null || true)
            case "$_dres" in streaming|direct_released) return 0 ;; esac
            [ "$_dph" = "l3_active" ] && return 0
        fi
    fi
    return 1
}

start_engine() {
    mkdir -p "$STATE_DIR" /var/run/syspulse-portal

    iface=$(dbus get portalbitrate_iface)
    [ -n "$iface" ] || iface="br0"
    ps5_ip=$(dbus get portalbitrate_ps5_ip)
    portal_ip=$(dbus get portalbitrate_portal_ip)
    ps5_mac_raw=$(dbus get portalbitrate_ps5_mac)
    portal_mac_raw=$(dbus get portalbitrate_portal_mac)
    bitrate=$(dbus get portalbitrate_bitrate)
    debug=$(dbus get portalbitrate_debug)

    if ! is_valid_iface "$iface"; then
        echo "invalid_iface"
        return 1
    fi
    if ! is_valid_ipv4 "$ps5_ip" || ! is_valid_ipv4 "$portal_ip"; then
        echo "invalid_ip"
        return 1
    fi
    if [ "$ps5_ip" = "$portal_ip" ]; then
        echo "same_ip"
        return 1
    fi
    if [ ! -x "$ENGINE_BIN" ]; then
        echo "missing_engine"
        return 1
    fi

    case "$bitrate" in
        65M|100M|200M) ;;
        *) bitrate="100M" ;;
    esac
    engine_mode="direct"
    dbus set portalbitrate_mode=direct >/dev/null 2>&1 || true

    ps5_mac=""
    if [ -n "$ps5_mac_raw" ]; then
        ps5_mac=$(normalize_mac "$ps5_mac_raw" 2>/dev/null || true)
    fi
    portal_mac=""
    if [ -n "$portal_mac_raw" ]; then
        portal_mac=$(normalize_mac "$portal_mac_raw" 2>/dev/null || true)
    fi

    _healed_ps5=$(heal_dhcp_drift_ip "ps5" "$ps5_ip" "$ps5_mac" "$portal_ip" 2>/dev/null || true)
    [ -n "$_healed_ps5" ] && ps5_ip="$_healed_ps5"
    _healed_portal=$(heal_dhcp_drift_ip "portal" "$portal_ip" "$portal_mac" "$ps5_ip" 2>/dev/null || true)
    [ -n "$_healed_portal" ] && portal_ip="$_healed_portal"

    for _vr in ps5 portal; do
        if [ "$_vr" = "ps5" ]; then
            _vip="$ps5_ip"
            _vmac="$ps5_mac"
        else
            _vip="$portal_ip"
            _vmac="$portal_mac"
        fi
        _vcur=$(dbus get "portalbitrate_verified_$_vr" 2>/dev/null || true)
        if [ -n "$_vcur" ]; then
            _vcur_ip="${_vcur%%|*}"
            _vcur_mac="${_vcur#*|}"
            if [ "$_vcur_ip" != "$_vip" ] || { [ -n "$_vmac" ] && [ -n "$_vcur_mac" ] && [ "$_vcur_mac" != "$_vmac" ]; }; then
                dbus remove "portalbitrate_verified_$_vr" >/dev/null 2>&1 || true
            fi
        fi
    done

    stop_engine

    if [ "$debug" = "1" ]; then
        collect_debug_env
        append_debug_summary_to_log
    fi

    set -- \
        --interface "$iface" \
        --bitrate "$bitrate" \
        --mode "$engine_mode" \
        --ps5 "$ps5_ip" \
        --portal "$portal_ip" \
        --watch \
        --status-file "$STATUS_FILE" \
        --log-file "$LOG_FILE"
    [ -n "$ps5_mac" ] && set -- "$@" --ps5-mac-hint "$ps5_mac"
    [ -n "$portal_mac" ] && set -- "$@" --portal-mac-hint "$portal_mac"
    [ "$debug" = "1" ] && set -- "$@" --debug
    set -- "$@" --learn-cmd "$KSROOT/scripts/portalbitrate_config.sh"

    # musl 静态二进制仅读取 TZ 环境变量或 /etc/localtime，部分高通固件仅有 /etc/TZ
    _tz="${TZ:-}"
    if [ -z "$_tz" ] && [ -r /etc/TZ ]; then
        _tz=$(tr -d '\r\n ' < /etc/TZ 2>/dev/null || true)
    fi
    if [ -z "$_tz" ]; then
        _tz=$(nv_get time_zone_x | tr -d '\r\n ')
        _tz="${_tz%%_*}"
    fi
    [ -n "$_tz" ] || _tz="CST-8"

    # 不传递 --parent-pid，并重定向所有描述符，防止 httpdb 等待子进程退出而卡死
    TZ="$_tz" "$ENGINE_BIN" "$@" </dev/null >/dev/null 2>&1 &
    _wait_i=0
    while [ "$_wait_i" -lt 3 ]; do
        sleep 1
        if get_alive_pid >/dev/null 2>&1; then
            echo "ok"
            return 0
        fi
        _wait_i=$((_wait_i + 1))
    done
    echo "start_failed"
    return 1
}

do_restore() {
    iface=$(dbus get portalbitrate_iface)
    [ -n "$iface" ] || iface="br0"
    ps5_ip=$(dbus get portalbitrate_ps5_ip)
    portal_ip=$(dbus get portalbitrate_portal_ip)

    dbus set portalbitrate_enable=0
    stop_engine

    if [ -x "$ENGINE_BIN" ] && is_valid_iface "$iface"; then
        set -- --restore --interface "$iface"
        is_valid_ipv4 "$ps5_ip" && set -- "$@" --ps5 "$ps5_ip"
        is_valid_ipv4 "$portal_ip" && set -- "$@" --portal "$portal_ip"
        "$ENGINE_BIN" "$@" >/dev/null 2>&1 || true
    fi
    write_stopped_from_dbus
}

case "$ACTION" in
    apply)
        acquire_lock || true
        rm -f "$DIAG_TEMP_MARK"
        if [ "$(dbus get portalbitrate_enable)" = "1" ]; then
            res=$(start_engine || true)
            if [ "$res" != "ok" ]; then
                dbus set portalbitrate_enable=0
            fi
            reply_http "${res:-start_failed}"
        else
            do_restore
            reply_http "ok"
        fi
        ;;
    start|restart)
        acquire_lock || true
        rm -f "$DIAG_TEMP_MARK"
        dbus set portalbitrate_enable=1
        res=$(start_engine || true)
        reply_http "${res:-start_failed}"
        ;;
    stop|restore)
        acquire_lock || true
        rm -f "$DIAG_TEMP_MARK"
        do_restore
        reply_http "ok"
        ;;
    diag_start)
        acquire_lock || true
        if is_engine_streaming_now; then
            write_diag_ctrl '{"ok":false,"reason":"already_streaming"}'
            reply_http "ok"
            exit 0
        fi
        rm -f "$DIAG_STATUS_FILE"
        _now_ts=$(date +%s 2>/dev/null || echo 0)
        case "$_now_ts" in ''|*[!0-9]*) _now_ts=0 ;; esac
        if get_alive_pid >/dev/null 2>&1; then
            write_diag_ctrl "{\"ok\":true,\"diag_started_ts\":${_now_ts},\"temp_started\":false}"
            reply_http "ok"
            exit 0
        fi
        _prev_en=$(db_get portalbitrate_enable)
        [ -n "$_prev_en" ] || _prev_en="0"
        mkdir -p "$STATE_DIR"
        printf '%s|%s\n' "$_prev_en" "$_now_ts" > "$DIAG_TEMP_MARK"
        res=$(start_engine || true)
        if [ "$res" != "ok" ]; then
            rm -f "$DIAG_TEMP_MARK"
            _safe_res=$(json_clean "${res:-start_failed}")
            write_diag_ctrl "{\"ok\":false,\"reason\":\"${_safe_res}\"}"
            reply_http "ok"
            exit 0
        fi
        write_diag_ctrl "{\"ok\":true,\"diag_started_ts\":${_now_ts},\"temp_started\":true}"
        reply_http "ok"
        ;;
    diag_stop)
        acquire_lock || true
        if [ ! -f "$DIAG_TEMP_MARK" ]; then
            write_diag_ctrl '{"ok":true,"kept_running":true}'
            reply_http "ok"
            exit 0
        fi
        _mark=$(cat "$DIAG_TEMP_MARK" 2>/dev/null || echo "0|0")
        _prev_en="${_mark%%|*}"
        _start_ts="${_mark#*|}"
        if is_diag_session_connected "$_start_ts"; then
            # 连上串流后保留引擎运行，避免掐断已建立的会话
            dbus set portalbitrate_enable=1 >/dev/null 2>&1 || true
            rm -f "$DIAG_TEMP_MARK"
            write_diag_ctrl '{"ok":true,"kept_running":true}'
            reply_http "ok"
            exit 0
        fi
        rm -f "$DIAG_TEMP_MARK"
        if [ "$_prev_en" != "1" ]; then
            do_restore
            write_diag_ctrl '{"ok":true,"kept_running":false}'
        else
            write_diag_ctrl '{"ok":true,"kept_running":true}'
        fi
        reply_http "ok"
        ;;
    clear_log)
        mkdir -p "$STATE_DIR"
        : > "$LOG_FILE"
        reply_http "ok"
        ;;
    diag_export)
        export_diag_report
        reply_http "ok"
        ;;
    set_lang)
        lang=$(dbus get portalbitrate_lang 2>/dev/null || true)
        case "$lang" in
            zh|en) ;;
            *)
                lang="zh"
                dbus set portalbitrate_lang=zh >/dev/null 2>&1 || true
                ;;
        esac
        reply_http "ok"
        ;;
    learn)
        [ -z "$HTTP_ID" ] || { reply_http "forbidden"; exit 1; }
        role="${2:-}"
        ip="${3:-}"
        mac_raw="${4:-}"
        case "$role" in
            ps5) other_key="portalbitrate_portal_ip" ;;
            portal) other_key="portalbitrate_ps5_ip" ;;
            *) exit 0 ;;
        esac
        is_valid_ipv4 "$ip" || exit 0
        mac=$(normalize_mac "$mac_raw" 2>/dev/null || true)
        [ -n "$mac" ] || exit 0
        other_ip=$(dbus get "$other_key" 2>/dev/null || true)
        [ "$ip" = "$other_ip" ] && exit 0
        cur_ip=$(dbus get "portalbitrate_${role}_ip" 2>/dev/null || true)
        cur_mac=$(dbus get "portalbitrate_${role}_mac" 2>/dev/null || true)
        if [ "$ip" != "$cur_ip" ]; then
            dbus set "portalbitrate_${role}_ip=$ip" >/dev/null 2>&1 || true
        fi
        if [ "$mac" != "$cur_mac" ]; then
            dbus set "portalbitrate_${role}_mac=$mac" >/dev/null 2>&1 || true
        fi
        v_cur=$(dbus get "portalbitrate_verified_$role" 2>/dev/null || true)
        if [ -n "$v_cur" ]; then
            v_mac="${v_cur#*|}"
            if [ -n "$v_mac" ] && [ "$v_mac" != "$mac" ]; then
                dbus remove "portalbitrate_verified_$role" >/dev/null 2>&1 || true
            elif [ "${v_cur%%|*}" != "$ip" ]; then
                dbus set "portalbitrate_verified_$role=$ip|$mac" >/dev/null 2>&1 || true
            fi
        fi
        exit 0
        ;;
    verify)
        [ -z "$HTTP_ID" ] || { reply_http "forbidden"; exit 1; }
        v_ps5_ip="${2:-}"; v_portal_ip="${4:-}"
        is_valid_ipv4 "$v_ps5_ip" || exit 0
        is_valid_ipv4 "$v_portal_ip" || exit 0
        [ "$v_ps5_ip" = "$v_portal_ip" ] && exit 0
        v_ps5_mac=$(normalize_mac "${3:-}" 2>/dev/null || true)
        v_portal_mac=$(normalize_mac "${5:-}" 2>/dev/null || true)
        db_ps5_ip=$(dbus get portalbitrate_ps5_ip 2>/dev/null || true)
        db_ps5_mac=$(normalize_mac "$(dbus get portalbitrate_ps5_mac 2>/dev/null || true)" 2>/dev/null || true)
        db_portal_ip=$(dbus get portalbitrate_portal_ip 2>/dev/null || true)
        db_portal_mac=$(normalize_mac "$(dbus get portalbitrate_portal_mac 2>/dev/null || true)" 2>/dev/null || true)
        if [ "$v_ps5_ip" != "$db_ps5_ip" ]; then
            [ -n "$v_ps5_mac" ] && { [ -z "$db_ps5_mac" ] || [ "$v_ps5_mac" = "$db_ps5_mac" ]; } || exit 0
        fi
        if [ "$v_portal_ip" != "$db_portal_ip" ]; then
            [ -n "$v_portal_mac" ] && { [ -z "$db_portal_mac" ] || [ "$v_portal_mac" = "$db_portal_mac" ]; } || exit 0
        fi
        for v_role in ps5 portal; do
            if [ "$v_role" = "ps5" ]; then
                v_ip="$v_ps5_ip"; v_mac="$v_ps5_mac"; d_ip="$db_ps5_ip"; d_mac="$db_ps5_mac"
            else
                v_ip="$v_portal_ip"; v_mac="$v_portal_mac"; d_ip="$db_portal_ip"; d_mac="$db_portal_mac"
            fi
            [ "$v_ip" != "$d_ip" ] && dbus set "portalbitrate_${v_role}_ip=$v_ip" >/dev/null 2>&1 || true
            [ -n "$v_mac" ] && [ "$v_mac" != "$d_mac" ] && dbus set "portalbitrate_${v_role}_mac=$v_mac" >/dev/null 2>&1 || true
            v_val="$v_ip|$v_mac"
            v_cur=$(dbus get "portalbitrate_verified_$v_role" 2>/dev/null || true)
            [ "$v_val" != "$v_cur" ] && dbus set "portalbitrate_verified_$v_role=$v_val" >/dev/null 2>&1 || true
        done
        exit 0
        ;;
    unverify)
        [ -z "$HTTP_ID" ] || { reply_http "forbidden"; exit 1; }
        case "${2:-}" in ps5|portal) ;; *) exit 0 ;; esac
        v_cur=$(dbus get "portalbitrate_verified_$2" 2>/dev/null || true)
        [ -n "$v_cur" ] && dbus remove "portalbitrate_verified_$2" >/dev/null 2>&1 || true
        exit 0
        ;;
    boot_start)
        [ -z "$HTTP_ID" ] || { reply_http "forbidden"; exit 1; }
        spawn_boot_wait
        exit 0
        ;;
    boot_wait)
        [ -z "$HTTP_ID" ] || { reply_http "forbidden"; exit 1; }
        mkdir -p "$STATE_DIR"
        if ! mkdir "$BOOT_LOCK_DIR" 2>/dev/null; then
            _bpid=$(tr -cd '0-9' < "$BOOT_LOCK_DIR/pid" 2>/dev/null || true)
            if [ -n "$_bpid" ] && kill -0 "$_bpid" 2>/dev/null; then
                exit 0
            fi
            rm -rf "$BOOT_LOCK_DIR" 2>/dev/null || true
            mkdir "$BOOT_LOCK_DIR" 2>/dev/null || exit 0
        fi
        printf '%s\n' "$$" > "$BOOT_LOCK_DIR/pid" 2>/dev/null || true
        trap 'release_boot_lock; release_lock' EXIT INT TERM

        _try=0
        while [ "$_try" -lt 20 ]; do
            if get_alive_pid >/dev/null 2>&1; then
                exit 0
            fi
            _en=$(db_get portalbitrate_enable)
            if [ "$_en" = "0" ]; then
                exit 0
            fi
            if [ "$_en" != "1" ]; then
                _try=$((_try + 1))
                sleep 3
                continue
            fi
            _iface=$(db_get portalbitrate_iface)
            [ -n "$_iface" ] || _iface="br0"
            if ! iface_has_ipv4 "$_iface"; then
                _try=$((_try + 1))
                sleep 3
                continue
            fi
            if ! acquire_lock; then
                _try=$((_try + 1))
                sleep 3
                continue
            fi
            if get_alive_pid >/dev/null 2>&1; then
                release_lock
                exit 0
            fi
            if [ "$(db_get portalbitrate_enable)" != "1" ]; then
                release_lock
                exit 0
            fi
            res=$(start_engine || true)
            release_lock
            case "$res" in
                ok)
                    has_cmd logger && logger -t portalbitrate "boot autostart succeeded on $_iface" 2>/dev/null || true
                    exit 0
                    ;;
                invalid_ip|same_ip|missing_engine)
                    exit 1
                    ;;
            esac
            _try=$((_try + 1))
            sleep 3
        done
        has_cmd logger && logger -t portalbitrate "boot autostart timed out waiting for network/dbus" 2>/dev/null || true
        exit 1
        ;;
    start_nat)
        _en=$(db_get portalbitrate_enable)
        if [ "$_en" = "0" ]; then
            exit 0
        elif [ "$_en" = "1" ]; then
            acquire_lock || true
            pid=$(get_alive_pid 2>/dev/null || true)
            if [ -n "$pid" ]; then
                kill -USR1 "$pid" 2>/dev/null || true
                release_lock
            else
                release_lock
                spawn_boot_wait
            fi
        else
            spawn_boot_wait
        fi
        ;;
    *)
        reply_http "invalid_action"
        exit 1
        ;;
esac
