#!/bin/sh

case "$1" in
    ''|*[!0-9]*) exit 1 ;;
esac
[ "${#1}" -le 8 ] || exit 1

export KSROOT=/koolshare
. "$KSROOT/scripts/base.sh"

mkdir -p /tmp/upload /var/run/portalbitrate

PID_FILE="/var/run/syspulse-portal/syspulse_psportal.pid"
STATE_DIR="/var/run/portalbitrate"
STATUS_FILE="$STATE_DIR/status.json"
DIAG_STATUS_FILE="$STATE_DIR/status.diag.json"
LOG_FILE="$STATE_DIR/engine.log"
ENGINE_BIN="$KSROOT/bin/portal_engine"

is_valid_iface_name() {
    case "$1" in
        ''|*[!a-zA-Z0-9._-]*) return 1 ;;
    esac
    [ "${#1}" -le 15 ] || return 1
    return 0
}

is_valid_ipv4_addr() {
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

norm_mac() {
    printf '%s\n' "$1" | tr 'A-F-' 'a-f:' | awk '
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

write_status_output() {
    out_file="/tmp/upload/portalbitrate_status.json"
    tmp_file="${out_file}.tmp.$$"

    alive_pid=$(get_alive_pid 2>/dev/null || true)
    [ -n "$alive_pid" ] || alive_pid=0

    bridge_nf="0"
    if [ -r /proc/sys/net/bridge/bridge-nf-call-iptables ]; then
        bridge_nf=$(tr -cd '0-9' < /proc/sys/net/bridge/bridge-nf-call-iptables 2>/dev/null)
        [ -n "$bridge_nf" ] || bridge_nf="0"
    fi

    ap_isolate="0"
    if which nvram >/dev/null 2>&1; then
        for _wk in wl0_ap_isolate wl1_ap_isolate wl2_ap_isolate wl3_ap_isolate; do
            _wv=$(nvram get "$_wk" 2>/dev/null | tr -cd '0-9')
            if [ "$_wv" = "1" ]; then
                ap_isolate="1"
                break
            fi
        done
    fi

    enable="0"
    iface="br0"
    bitrate="100M"
    mode="direct"
    ps5_ip=""
    ps5_mac=""
    portal_ip=""
    portal_mac=""
    debug="0"
    verified_ps5=""
    verified_portal=""

    db_cache="$STATE_DIR/.db_cache.$$"
    if which dbus >/dev/null 2>&1; then
        dbus list portalbitrate_ > "$db_cache" 2>/dev/null || true
        while IFS='=' read -r k v; do
            case "$k" in
                portalbitrate_enable) enable="$v" ;;
                portalbitrate_iface) [ -n "$v" ] && iface="$v" ;;
                portalbitrate_bitrate) [ -n "$v" ] && bitrate="$v" ;;
                portalbitrate_mode) mode="$v" ;;
                portalbitrate_ps5_ip) ps5_ip="$v" ;;
                portalbitrate_ps5_mac) ps5_mac="$v" ;;
                portalbitrate_portal_ip) portal_ip="$v" ;;
                portalbitrate_portal_mac) portal_mac="$v" ;;
                portalbitrate_debug) debug="$v" ;;
                portalbitrate_verified_ps5) verified_ps5="$v" ;;
                portalbitrate_verified_portal) verified_portal="$v" ;;
            esac
        done < "$db_cache"
        rm -f "$db_cache"
        mod_ver=$(dbus get softcenter_module_portalbitrate_version 2>/dev/null || true)
    else
        mod_ver=""
    fi

    log_src="/dev/null"
    [ -r "$LOG_FILE" ] && log_src="$LOG_FILE"

    now_ts=$(date +%s 2>/dev/null || echo 0)
    case "$now_ts" in ''|*[!0-9]*) now_ts=0 ;; esac

    tail -n 80 "$log_src" 2>/dev/null | tr -d '\000' | awk \
        -v pid="$alive_pid" \
        -v bnf="$bridge_nf" \
        -v apis="$ap_isolate" \
        -v en="${enable:-0}" \
        -v ifc="${iface:-br0}" \
        -v br="${bitrate:-100M}" \
        -v md="direct" \
        -v ps5ip="$ps5_ip" \
        -v ps5mac="$ps5_mac" \
        -v portip="$portal_ip" \
        -v portmac="$portal_mac" \
        -v dbg="${debug:-0}" \
        -v vps5="$verified_ps5" \
        -v vport="$verified_portal" \
        -v ver="${mod_ver:-0.1.1}" \
        -v nowts="$now_ts" \
        -v status_path="$STATUS_FILE" \
        -v diag_path="$DIAG_STATUS_FILE" '
        function jesc(s) {
            gsub(/\\/, "\\\\", s)
            gsub(/"/, "\\\"", s)
            gsub(/\t/, "\\t", s)
            gsub(/\r/, "", s)
            gsub(/[\001-\010\013\014\016-\037]/, "", s)
            return s
        }
        BEGIN {
            eng = "null"
            if ((getline raw_st < status_path) > 0) {
                gsub(/\r/, "", raw_st)
                if (raw_st ~ /^\{.*\}$/) {
                    eng = raw_st
                }
            }
            close(status_path)

            diag = "null"
            if ((getline raw_dg < diag_path) > 0) {
                gsub(/\r/, "", raw_dg)
                if (raw_dg ~ /^\{.*\}$/) {
                    diag = raw_dg
                }
            }
            close(diag_path)

            printf "{\"alive_pid\":%d,\"running\":%s,\"bridge_nf_iptables\":%d,\"ap_isolate\":%d,\"version\":\"%s\",\"server_time\":%.0f,",
                pid, (pid > 0 ? "true" : "false"), bnf, apis, jesc(ver), nowts + 0
            printf "\"config\":{\"enable\":\"%s\",\"iface\":\"%s\",\"bitrate\":\"%s\",\"mode\":\"%s\",\"ps5_ip\":\"%s\",\"ps5_mac\":\"%s\",\"portal_ip\":\"%s\",\"portal_mac\":\"%s\",\"debug\":\"%s\",\"verified_ps5\":\"%s\",\"verified_portal\":\"%s\"},",
                jesc(en), jesc(ifc), jesc(br), jesc(md), jesc(ps5ip), jesc(ps5mac), jesc(portip), jesc(portmac), jesc(dbg), jesc(vps5), jesc(vport)
            printf "\"engine\":%s,\"diag\":%s,\"log\":\"", eng, diag
            first_line = 1
        }
        {
            if (!first_line) printf "\\n"
            first_line = 0
            printf "%s", jesc($0)
        }
        END {
            printf "\"}\n"
        }
    ' > "$tmp_file"
    mv -f "$tmp_file" "$out_file"
}

write_devices_output() {
    out_file="/tmp/upload/portalbitrate_devices.json"
    tmp_file="${out_file}.tmp.$$"

    wan_ifaces=" "
    if which nvram >/dev/null 2>&1; then
        for _wk in wan0_ifname wan1_ifname wan0_gw_ifname wan1_gw_ifname wan0_pppoe_ifname wan1_pppoe_ifname; do
            _wi=$(nvram get "$_wk" 2>/dev/null | tr -d '\r\n\000 ')
            [ -n "$_wi" ] && wan_ifaces="${wan_ifaces}${_wi} "
        done
    fi

    br_ifaces_list=""
    other_ifaces_list=""
    for p in /sys/class/net/*; do
        [ -d "$p" ] || continue
        name=${p##*/}
        case "$name" in
            lo|tun*|tap*|wg*|ppp*|veth*|docker*|sit*|gre*|ifb*|teql*|ip6*|spu*|bcmsw*|bond*|tailscale*|zt*) continue ;;
        esac
        case "$name" in
            br*) ;;
            *)
                case "$wan_ifaces" in
                    *" $name "*) continue ;;
                esac
                ;;
        esac
        oper=$(cat "$p/operstate" 2>/dev/null || echo "")
        [ "$oper" = "down" ] && continue
        ip_cidr=$(ip -4 addr show dev "$name" 2>/dev/null | awk '/inet /{print $2; exit}')
        if [ -z "$ip_cidr" ]; then
            ip_cidr=$(ifconfig "$name" 2>/dev/null | awk '/inet addr:/{sub(/^addr:/, "", $2); print $2; exit}')
        fi
        [ -n "$ip_cidr" ] || continue
        case "$name" in
            br*) br_ifaces_list="${br_ifaces_list}${name}|${ip_cidr};" ;;
            *) other_ifaces_list="${other_ifaces_list}${name}|${ip_cidr};" ;;
        esac
    done
    ifaces_list="${br_ifaces_list}${other_ifaces_list}"

    lease_file="/dev/null"
    [ -r /var/lib/misc/dnsmasq.leases ] && lease_file="/var/lib/misc/dnsmasq.leases"
    arp_file="/dev/null"
    [ -r /proc/net/arp ] && arp_file="/proc/net/arp"

    custom_file="$STATE_DIR/.custom_clients.$$"
    static_file="$STATE_DIR/.dhcp_static.$$"
    : > "$custom_file"
    : > "$static_file"
    if which nvram >/dev/null 2>&1; then
        nvram get custom_clientlist 2>/dev/null | tr -d '\000' > "$custom_file" || true
        nvram get dhcp_staticlist 2>/dev/null | tr -d '\000' > "$static_file" || true
    fi

    if ! awk -v ifaces_raw="$ifaces_list" -v wan_ifaces="$wan_ifaces" '
        function jesc(s) {
            gsub(/\\/, "\\\\", s)
            gsub(/"/, "\\\"", s)
            gsub(/\t/, "\\t", s)
            gsub(/\r|\n/, " ", s)
            gsub(/[\001-\010\013\014\016-\037]/, "", s)
            return s
        }
        function is_mac(s) {
            return (s ~ /^[0-9a-f][0-9a-f]:[0-9a-f][0-9a-f]:[0-9a-f][0-9a-f]:[0-9a-f][0-9a-f]:[0-9a-f][0-9a-f]:[0-9a-f][0-9a-f]$/)
        }
        function is_non_handheld(name,    low) {
            low = tolower(name)
            if (index(low, "portal") > 0) return 0
            if (low ~ /(bravia|xperia|walkman|alpha|ilce-|soundbar|ht-a|ht-s|ht-g|ht-z|str-|wh-1000|wf-1000|xr-|kd-|kdl-|psvr|speaker|srs-|vpl-)/) return 1
            if (index(low, "tv") > 0 && index(low, "ps") == 0) return 1
            return 0
        }
        BEGIN {
            split("00:04:1f 00:13:15 00:15:c1 00:19:c5 00:1d:0d 00:1f:a7 00:22:a6 00:24:8d 00:d9:d1 00:e4:21 04:f7:78 0c:70:43 0c:fe:45 28:0d:fc 28:40:dd 2c:9e:00 2c:cc:44 50:b0:3b 54:e6:fd 5c:84:3c 5c:96:66 68:28:6c 70:66:2a 70:9e:29 78:c8:81 78:e0:4d 84:e6:57 90:47:48 98:fa:2e 9c:37:cb a8:47:4a a8:e3:ee b4:0a:d8 b4:1f:4d bc:33:29 bc:60:a7 c0:15:1b c8:4a:a0 c8:63:f1 d4:4b:5e d4:f7:d5 e8:6e:3a ec:74:8c f4:64:12 f8:46:1c f8:d0:ac fc:0f:e6 fc:ca:40", s_arr, " ")
            for (i in s_arr) sie_oui[s_arr[i]] = 1

            split("00:01:4a 00:0a:d9 00:0e:07 00:0f:de 00:12:ee 00:13:a9 00:16:20 00:16:b8 00:18:13 00:19:63 00:1a:75 00:1a:80 00:1b:59 00:1c:a4 00:1d:28 00:1d:ba 00:1e:45 00:1e:dc 00:1f:e4 00:21:9e 00:22:98 00:23:45 00:23:f1 00:24:be 00:24:ef 00:25:e7 00:eb:2d 04:5d:4b 08:00:46 10:4f:a8 14:3f:a6 18:00:2d 1c:7b:21 20:54:76 24:21:ab 28:3f:69 2c:97:ed 30:17:c8 30:39:26 30:75:12 30:a8:db 30:f9:ed 38:18:4c 38:78:62 3c:01:ef 3c:07:71 3c:38:f4 40:16:7e 40:2b:a1 40:40:a7 40:b8:37 44:74:6c 44:d4:e0 4c:21:d0 50:12:5c 54:26:3d 54:42:49 54:53:ed 58:17:0c 58:18:62 58:48:22 5c:b5:24 68:76:4f 6c:0e:0d 6c:23:b9 6c:b2:27 70:26:05 78:84:3c 80:99:e7 84:00:d2 84:20:96 84:8e:df 84:c7:ea 84:e0:f4 88:c9:e8 8c:64:22 90:c1:15 94:ce:2c 94:db:56 9c:5c:f9 a0:e4:53 ac:80:0a ac:9b:0a b4:52:7d b4:52:7e b8:f9:34 bc:6e:64 c4:3a:be cc:98:8b cc:de:80 d0:51:62 d4:38:9c d8:d4:3c e0:63:e5 e8:9e:b4 f0:bf:97 f8:4e:17 fc:f1:52", y_arr, " ")
            for (i in y_arr) sony_oui[y_arr[i]] = 1
        }
        FILENAME ~ /\.custom_clients\./ {
            n_items = split($0, items, "<")
            for (i = 1; i <= n_items; i++) {
                if (items[i] == "") continue
                nf = split(items[i], f, ">")
                if (nf >= 2) {
                    cname = f[1]
                    cmac = tolower(f[2])
                    gsub(/-/, ":", cmac)
                    if (cname != "" && is_mac(cmac)) {
                        custom_name[cmac] = cname
                    }
                }
            }
            next
        }
        FILENAME ~ /\.dhcp_static\./ {
            n_items = split($0, items, "<")
            for (i = 1; i <= n_items; i++) {
                if (items[i] == "") continue
                nf = split(items[i], f, ">")
                if (nf >= 2) {
                    smac = tolower(f[1])
                    gsub(/-/, ":", smac)
                    sip = f[2]
                    if (is_mac(smac) && sip ~ /^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+$/) {
                        static_mac[sip] = smac
                        seen_ip[sip] = 1
                        shost = ""
                        if (nf >= 4 && f[4] != "") {
                            shost = f[4]
                        } else if (nf >= 3 && f[3] != "" && f[3] !~ /^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+$/) {
                            shost = f[3]
                        }
                        if (shost != "") static_host[sip] = shost
                    }
                }
            }
            next
        }
        FILENAME ~ /dnsmasq\.leases$/ {
            if (NF >= 4) {
                mac = tolower($2)
                ip = $3
                host = ($4 == "*" ? "" : $4)
                if (ip ~ /^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+$/) {
                    lease_mac[ip] = mac
                    if (host != "") lease_host[ip] = host
                    seen_ip[ip] = 1
                }
            }
            next
        }
        FILENAME ~ /\/proc\/net\/arp$/ {
            if (FNR == 1 || NF < 6) next
            ip = $1
            fl = tolower($3)
            mac = tolower($4)
            dev = $6
            if (fl !~ /^0x[0-9a-f]*[2367abef]$/) next
            if (mac == "00:00:00:00:00:00" || mac == "ff:ff:ff:ff:ff:ff") next
            if (dev ~ /^(lo|tun|tap|wg|ppp|veth|docker|tailscale|zt)/) next
            if (dev !~ /^br/ && index(wan_ifaces, " " dev " ") > 0) next
            arp_mac[ip] = mac
            arp_dev[ip] = dev
            seen_ip[ip] = 1
            next
        }
        END {
            printf "{\"interfaces\":["
            n_if = split(ifaces_raw, if_lines, ";")
            first_if = 1
            for (i = 1; i <= n_if; i++) {
                if (if_lines[i] == "") continue
                split(if_lines[i], parts, "|")
                if (!first_if) printf ","
                first_if = 0
                printf "{\"name\":\"%s\",\"cidr\":\"%s\"}", jesc(parts[1]), jesc(parts[2])
            }
            printf "],\"devices\":["
            first_dev = 1
            for (ip in seen_ip) {
                mac = (arp_mac[ip] != "" ? arp_mac[ip] : (lease_mac[ip] != "" ? lease_mac[ip] : static_mac[ip]))
                if (mac == "") continue
                online = (arp_mac[ip] != "" ? "true" : "false")
                host = custom_name[mac]
                if (host == "") host = static_host[ip]
                if (host == "") host = lease_host[ip]
                dev = arp_dev[ip]
                pfx = substr(mac, 1, 8)
                low = tolower(host)
                hint = ""
                if (index(low, "portal") > 0) {
                    hint = "portal"
                } else if (low ~ /(ps5|playstation)/) {
                    hint = "ps5"
                } else if (!is_non_handheld(host) && low ~ /pro/ && (pfx in sie_oui || pfx in sony_oui)) {
                    hint = "ps5"
                } else if (!is_non_handheld(host)) {
                    if (pfx in sie_oui) hint = "sie"
                    else if (pfx in sony_oui) hint = "sony"
                }
                if (!first_dev) printf ","
                first_dev = 0
                printf "{\"ip\":\"%s\",\"mac\":\"%s\",\"name\":\"%s\",\"iface\":\"%s\",\"hint\":\"%s\",\"online\":%s}",
                    jesc(ip), jesc(mac), jesc(host), jesc(dev), jesc(hint), online
            }
            printf "]}\n"
        }
    ' "$custom_file" "$static_file" "$lease_file" "$arp_file" > "$tmp_file" 2>/dev/null; then
        printf '{"interfaces":[],"devices":[]}\n' > "$tmp_file"
    fi

    rm -f "$custom_file" "$static_file"
    mv -f "$tmp_file" "$out_file"
}

write_diag_static_output() {
    out_file="/tmp/upload/portalbitrate_diag_static.json"
    tmp_file="${out_file}.tmp.$$"

    now_ts=$(date +%s 2>/dev/null || echo 0)
    case "$now_ts" in ''|*[!0-9]*) now_ts=0 ;; esac

    iface="br0"
    ps5_ip=""
    ps5_mac=""
    portal_ip=""
    portal_mac=""
    if which dbus >/dev/null 2>&1; then
        _v=$(dbus get portalbitrate_iface 2>/dev/null | tr -d '\r\000' || true)
        [ -n "$_v" ] && iface="$_v"
        ps5_ip=$(dbus get portalbitrate_ps5_ip 2>/dev/null | tr -d '\r\n\000 ' || true)
        ps5_mac=$(norm_mac "$(dbus get portalbitrate_ps5_mac 2>/dev/null || true)" 2>/dev/null || true)
        portal_ip=$(dbus get portalbitrate_portal_ip 2>/dev/null | tr -d '\r\n\000 ' || true)
        portal_mac=$(norm_mac "$(dbus get portalbitrate_portal_mac 2>/dev/null || true)" 2>/dev/null || true)
    fi
    is_valid_iface_name "$iface" || iface="br0"

    cur_mode="direct"
    if [ -r "$STATUS_FILE" ]; then
        _rm=$(awk '{ if (match($0, /"mode":"[^"]*"/)) { s = substr($0, RSTART + 8, RLENGTH - 9); print s; exit } }' "$STATUS_FILE" 2>/dev/null || true)
        [ -n "$_rm" ] && cur_mode="$_rm"
    fi

    # 1. route_topology
    rt_status="fail"
    rt_szh="地址未配置"
    rt_sen="IP not configured"
    rt_dzh="请先填写有效的 PS5 与 PS Portal IPv4 地址。"
    rt_den="Configure valid IPv4 addresses for PS5 and PS Portal first."
    is_cross_subnet="0"
    if is_valid_ipv4_addr "$ps5_ip" && is_valid_ipv4_addr "$portal_ip"; then
        if which ip >/dev/null 2>&1; then
            _r1=$(ip route get "$ps5_ip" 2>/dev/null | head -n 1 || true)
            _r2=$(ip route get "$portal_ip" 2>/dev/null | head -n 1 || true)
            _d1=$(printf '%s\n' "$_r1" | awk '{for(i=1;i<NF;i++) if($i=="dev"){print $(i+1); exit}}')
            _d2=$(printf '%s\n' "$_r2" | awk '{for(i=1;i<NF;i++) if($i=="dev"){print $(i+1); exit}}')
            _v1=$(printf '%s\n' "$_r1" | awk '{for(i=1;i<NF;i++) if($i=="via"){print $(i+1); exit}}')
            _v2=$(printf '%s\n' "$_r2" | awk '{for(i=1;i<NF;i++) if($i=="via"){print $(i+1); exit}}')
            if [ "$_d1" = "$iface" ] && [ "$_d2" = "$iface" ] && [ -z "$_v1" ] && [ -z "$_v2" ]; then
                rt_status="pass"
                rt_szh="同网段 (${iface})"
                rt_sen="Same LAN (${iface})"
                rt_dzh="PS5 与 Portal 均直连在 ${iface} 二层网段内。"
                rt_den="Both PS5 and Portal are directly reachable on ${iface}."
            else
                is_cross_subnet="1"
                if [ "$cur_mode" = "l3" ]; then
                    rt_status="pass"
                    rt_szh="跨网段 (三层 L3)"
                    rt_sen="Cross-subnet (L3)"
                    rt_dzh="PS5 出口 ${_d1:-?}${_v1:+ via $_v1}，Portal 出口 ${_d2:-?}${_v2:+ via $_v2}；已启用三层 NFQUEUE 模式。"
                    rt_den="PS5 via ${_d1:-?}${_v1:+ gw $_v1}, Portal via ${_d2:-?}${_v2:+ gw $_v2}; L3 NFQUEUE mode is active."
                else
                    rt_status="warn"
                    rt_szh="跨网段/不同接口"
                    rt_sen="Cross-subnet"
                    rt_dzh="PS5 出口 ${_d1:-?}${_v1:+ via $_v1}，Portal 出口 ${_d2:-?}${_v2:+ via $_v2}；与 ${iface} 不同网段，启动后将自动尝试三层 NFQUEUE 模式。"
                    rt_den="PS5 via ${_d1:-?}${_v1:+ gw $_v1}, Portal via ${_d2:-?}${_v2:+ gw $_v2}; outside ${iface} L2. Engine will attempt L3 NFQUEUE automatically."
                fi
            fi
        else
            rt_status="warn"
            rt_szh="无法检测路由"
            rt_sen="Route check skipped"
            rt_dzh="固件缺少 ip 命令，跳过路由拓扑校验。"
            rt_den="Firmware lacks ip command; route topology check skipped."
        fi
    fi

    # 2. host_guard
    has_ipt="0"
    has_nft="0"
    if which iptables >/dev/null 2>&1 || [ -x /usr/sbin/iptables ] || [ -x /sbin/iptables ]; then
        has_ipt="1"
    fi
    if which nft >/dev/null 2>&1 || [ -x /usr/sbin/nft ] || [ -x /sbin/nft ]; then
        has_nft="1"
    fi
    has_nfq="0"
    if [ -r /proc/net/ip_tables_targets ] && grep -q 'NFQUEUE' /proc/net/ip_tables_targets 2>/dev/null; then
        has_nfq="1"
    elif which lsmod >/dev/null 2>&1 && lsmod 2>/dev/null | grep -qE 'xt_NFQUEUE|nfnetlink_queue'; then
        has_nfq="1"
    fi
    hw_accel=""
    _fc_dis=""
    _ctf_dis=""
    if which nvram >/dev/null 2>&1; then
        _fc_dis=$(nvram get fc_disable 2>/dev/null | tr -cd '0-9' || true)
        _ctf_dis=$(nvram get ctf_disable 2>/dev/null | tr -cd '0-9' || true)
    fi
    [ "$_fc_dis" = "0" ] && hw_accel="FlowCache"
    [ "$_ctf_dis" = "0" ] && hw_accel="${hw_accel:+${hw_accel}/}CTF"
    if [ -z "$hw_accel" ] && [ "$_fc_dis" != "1" ] && (which fcctl >/dev/null 2>&1 || [ -x /bin/fcctl ]); then
        _fcs=$(fcctl status 2>/dev/null | tr '\n' ' ' || true)
        case "$_fcs" in
            *Enabled*|*enabled*|*RUNNING*) hw_accel="FlowCache" ;;
        esac
    fi
    [ -r /sys/kernel/debug/hnat/hnat_version ] && hw_accel="${hw_accel:+${hw_accel}/}HWNAT"
    _has_qca_ecm="0"
    if [ -e /proc/sys/net/ecm/udp_denied_ports ]; then
        _has_qca_ecm="1"
    elif which lsmod >/dev/null 2>&1 && lsmod 2>/dev/null | grep -qE '^(ecm|qca_nss_sfe|qca_nss_ppe) '; then
        _has_qca_ecm="1"
    fi
    [ "$_has_qca_ecm" = "1" ] && hw_accel="${hw_accel:+${hw_accel}/}QCA-ECM"
    _ecm_bypassed="0"
    if [ -r /proc/sys/net/ecm/udp_denied_ports ] && awk '{for(i=1;i<=NF;i++) if($i=="9296") found=1} END{exit(found?0:1)}' /proc/sys/net/ecm/udp_denied_ports 2>/dev/null; then
        _ecm_bypassed="1"
    fi

    if [ "$has_ipt" = "0" ] && [ "$has_nft" = "0" ]; then
        hg_status="fail"
        hg_szh="缺少防火墙工具"
        hg_sen="No guard tool"
        hg_dzh="系统未找到可用的 iptables 或 nftables，无法挂载防旁路护栏。"
        hg_den="Neither iptables nor nftables found; bypass guard cannot be installed."
    elif { [ "$cur_mode" = "l3" ] || [ "$is_cross_subnet" = "1" ]; } && [ "$has_nfq" = "0" ]; then
        hg_status="fail"
        hg_szh="缺少 NFQUEUE 模块"
        hg_sen="Missing NFQUEUE"
        hg_dzh="跨网段三层模式需要 xt_NFQUEUE 内核模块，当前固件未检测到。"
        hg_den="Cross-subnet L3 mode requires xt_NFQUEUE, which is missing on this firmware."
    elif [ -n "$hw_accel" ] && [ "$cur_mode" != "l3" ]; then
        hg_status="warn"
        hg_szh="硬件加速已开 (${hw_accel})"
        hg_sen="HW Offload on (${hw_accel})"
        hg_dzh="护栏工具可用（iptables=${has_ipt}/nft=${has_nft}）；若直连握手被 ${hw_accel} 提前卸载，可在诊断失败后关闭硬件加速重试。"
        hg_den="Guard tools ready (iptables=${has_ipt}/nft=${has_nft}). If ${hw_accel} offloads handshake packets early, disable it and retry."
    elif [ "$cur_mode" = "l3" ] && [ -e /proc/sys/net/ecm/udp_denied_ports ]; then
        if [ "$_ecm_bypassed" = "1" ]; then
            hg_status="pass"
            hg_szh="护栏就绪 (ECM 已豁免 9296)"
            hg_sen="Guard ready (ECM 9296 bypassed)"
            hg_dzh="已将 UDP/9296 加入高通 ECM 豁免列表，其他流量仍走硬件加速。"
            hg_den="UDP/9296 is exempted from QCA ECM offload; other traffic stays hardware-accelerated."
        else
            hg_status="warn"
            hg_szh="ECM 未豁免 UDP/9296"
            hg_sen="ECM 9296 not bypassed"
            hg_dzh="检测到高通 ECM，但 /proc/sys/net/ecm/udp_denied_ports 未包含 9296，跨网段握手可能被硬件卸载绕过；请重启引擎自动添加。"
            hg_den="QCA ECM detected, but UDP/9296 is missing from /proc/sys/net/ecm/udp_denied_ports; restart engine to apply automatically."
        fi
    else
        hg_status="pass"
        _gt=""
        [ "$has_ipt" = "1" ] && _gt="iptables"
        [ "$has_nft" = "1" ] && _gt="${_gt:+${_gt}/}nft"
        hg_szh="护栏就绪 (${_gt})"
        hg_sen="Guard ready (${_gt})"
        if [ -n "$hw_accel" ]; then
            hg_dzh="护栏与 NFQUEUE 就绪，硬件加速：${hw_accel}。"
            hg_den="Guard and NFQUEUE ready; hardware offload: ${hw_accel}."
        else
            hg_dzh="防旁路护栏工具可用，未检测到开启的硬件快转加速。"
            hg_den="Bypass guard tool is ready; no active hardware offload detected."
        fi
    fi

    # 3. ps5_probe
    pp_status="fail"
    pp_szh="未配置 PS5 IP"
    pp_sen="PS5 IP missing"
    pp_dzh="请先填写有效的 PS5 IPv4 地址。"
    pp_den="Configure a valid PS5 IPv4 address first."
    if is_valid_ipv4_addr "$ps5_ip"; then
        if [ -x "$ENGINE_BIN" ]; then
            if [ "$is_cross_subnet" = "0" ]; then
                _pjson=$("$ENGINE_BIN" --probe-ps5 "$ps5_ip" "$iface" 2>/dev/null | head -n 1 || true)
            else
                _pjson=$("$ENGINE_BIN" --probe-ps5 "$ps5_ip" 2>/dev/null | head -n 1 || true)
            fi
            _pstate=$(printf '%s\n' "$_pjson" | awk '{ if (match($0, /"state":"[^"]*"/)) { print substr($0, RSTART + 9, RLENGTH - 10); exit } }')
            _ptcp=$(printf '%s\n' "$_pjson" | awk '{ if (match($0, /"tcp9295_ok":-?[0-9]+/)) { s=substr($0, RSTART + 13, RLENGTH - 13); print s; exit } }')
            _phost=$(printf '%s\n' "$_pjson" | awk '{ if (match($0, /"host_name":"[^"]*"/)) { print substr($0, RSTART + 13, RLENGTH - 14); exit } }')
            _prtt=$(printf '%s\n' "$_pjson" | awk '{ if (match($0, /"rtt_ms":[0-9.]+/)) { print substr($0, RSTART + 9, RLENGTH - 9); exit } }')
            case "$_pstate" in
                standby)
                    pp_status="pass"
                    pp_szh="休眠待机${_prtt:+ (${_prtt}ms)}"
                    pp_sen="Standby${_prtt:+ (${_prtt}ms)}"
                    pp_dzh="PS5 响应 DDP 休眠探测${_phost:+ (${_phost})}，可正常局域网唤醒；休眠态不测 TCP/9295。"
                    pp_den="PS5 answered DDP standby probe${_phost:+ (${_phost})}; Wake-on-LAN ready. TCP/9295 skipped in standby."
                    ;;
                awake)
                    if [ "$_ptcp" = "1" ]; then
                        pp_status="pass"
                        pp_szh="在线就绪${_prtt:+ (${_prtt}ms)}"
                        pp_sen="Awake & Ready${_prtt:+ (${_prtt}ms)}"
                        pp_dzh="PS5 在线且远程游玩 TCP/9295 端口可达${_phost:+ (${_phost})}。"
                        pp_den="PS5 is awake and Remote Play TCP/9295 is reachable${_phost:+ (${_phost})}."
                    elif [ "$_ptcp" = "0" ]; then
                        pp_status="warn"
                        pp_szh="在线但 9295 不通"
                        pp_sen="Awake, 9295 closed"
                        pp_dzh="PS5 在线${_phost:+ (${_phost})}，但 TCP/9295 未响应，请检查 PS5 设置中的「启用远程游玩」开关。"
                        pp_den="PS5 is awake${_phost:+ (${_phost})}, but TCP/9295 is unreachable. Check Enable Remote Play in PS5 settings."
                    else
                        pp_status="pass"
                        pp_szh="在线${_prtt:+ (${_prtt}ms)}"
                        pp_sen="Awake${_prtt:+ (${_prtt}ms)}"
                        pp_dzh="PS5 已响应 DDP 探测${_phost:+ (${_phost})}。"
                        pp_den="PS5 answered DDP probe${_phost:+ (${_phost})}."
                    fi
                    ;;
                *)
                    pp_status="fail"
                    pp_szh="未响应探测"
                    pp_sen="Unreachable"
                    pp_dzh="向 ${ps5_ip} 发送 DDP 探测超时，请确认 PS5 IP 正确、已开机或开启待机联网。"
                    pp_den="DDP probe to ${ps5_ip} timed out. Verify PS5 IP and ensure standby network access is enabled."
                    ;;
            esac
        else
            pp_status="fail"
            pp_szh="引擎文件缺失"
            pp_sen="Engine missing"
            pp_dzh="未找到可执行文件 ${ENGINE_BIN}。"
            pp_den="Executable ${ENGINE_BIN} not found."
        fi
    fi

    # 4. portal_mac
    lease_file="/dev/null"
    [ -r /var/lib/misc/dnsmasq.leases ] && lease_file="/var/lib/misc/dnsmasq.leases"
    arp_file="/dev/null"
    [ -r /proc/net/arp ] && arp_file="/proc/net/arp"
    static_file="$STATE_DIR/.diag_static_dhcp.$$"
    : > "$static_file"
    if which nvram >/dev/null 2>&1; then
        nvram get dhcp_staticlist 2>/dev/null | tr -d '\000' > "$static_file" || true
    fi
    _pm_line=$(awk \
        -v p5ip="$ps5_ip" -v p5m="$ps5_mac" \
        -v ptip="$portal_ip" -v ptm="$portal_mac" '
        function is_mac(s) {
            return (s ~ /^[0-9a-f][0-9a-f]:[0-9a-f][0-9a-f]:[0-9a-f][0-9a-f]:[0-9a-f][0-9a-f]:[0-9a-f][0-9a-f]:[0-9a-f][0-9a-f]$/)
        }
        FILENAME ~ /\.diag_static_dhcp\./ {
            n = split($0, items, "<")
            for (i = 1; i <= n; i++) {
                if (items[i] == "") continue
                nf = split(items[i], f, ">")
                if (nf >= 2) {
                    sm = tolower(f[1]); gsub(/-/, ":", sm)
                    si = f[2]
                    if (is_mac(sm) && si != "") static_mac[si] = sm
                }
            }
            next
        }
        FILENAME ~ /dnsmasq\.leases$/ {
            if (NF >= 3) {
                lm = tolower($2); gsub(/-/, ":", lm)
                if (is_mac(lm)) lease_mac[$3] = lm
            }
            next
        }
        FILENAME ~ /\/proc\/net\/arp$/ {
            if (FNR == 1 || NF < 6) next
            fl = tolower($3); am = tolower($4)
            if (fl !~ /^0x[0-9a-f]*[2367abef]$/) next
            if (am == "00:00:00:00:00:00" || am == "ff:ff:ff:ff:ff:ff") next
            arp_mac[$1] = am
            next
        }
        END {
            p5_live = (arp_mac[p5ip] != "" ? arp_mac[p5ip] : (lease_mac[p5ip] != "" ? lease_mac[p5ip] : static_mac[p5ip]))
            pt_live = (arp_mac[ptip] != "" ? arp_mac[ptip] : (lease_mac[ptip] != "" ? lease_mac[ptip] : static_mac[ptip]))
            pt_arp = (arp_mac[ptip] != "" ? 1 : 0)
            printf "%s|%s|%s|%s|%d\n", (arp_mac[p5ip] != "" ? 1 : 0), p5_live, pt_arp, pt_live, ((p5m != "" && p5_live != "" && p5m != p5_live) || (ptm != "" && pt_live != "" && ptm != pt_live)) ? 1 : 0
        }
    ' "$static_file" "$lease_file" "$arp_file" 2>/dev/null || echo "0||0||0")
    rm -f "$static_file"

    _p5_live=$(printf '%s\n' "$_pm_line" | cut -d'|' -f2)
    _pt_arp=$(printf '%s\n' "$_pm_line" | cut -d'|' -f3)
    _pt_live=$(printf '%s\n' "$_pm_line" | cut -d'|' -f4)
    _mac_conflict=$(printf '%s\n' "$_pm_line" | cut -d'|' -f5)

    if ! is_valid_ipv4_addr "$portal_ip"; then
        pm_status="fail"
        pm_szh="未配置 Portal IP"
        pm_sen="Portal IP missing"
        pm_dzh="请先填写有效的 PS Portal IPv4 地址。"
        pm_den="Configure a valid PS Portal IPv4 address first."
    elif [ "$_mac_conflict" = "1" ]; then
        pm_status="warn"
        pm_szh="MAC 记录冲突"
        pm_sen="MAC mismatch"
        pm_dzh="已保存 MAC 与实时 ARP/租约不一致（PS5: ${ps5_mac:-?} vs ${_p5_live:-?}；Portal: ${portal_mac:-?} vs ${_pt_live:-?}），可能发生 IP 漂移或冲突。"
        pm_den="Saved MAC differs from live ARP/lease (PS5: ${ps5_mac:-?} vs ${_p5_live:-?}; Portal: ${portal_mac:-?} vs ${_pt_live:-?}). Possible IP drift or conflict."
    elif [ "$_pt_arp" = "1" ]; then
        pm_status="pass"
        pm_szh="Portal 在线"
        pm_sen="Portal online"
        pm_dzh="Portal ARP 在线（${_pt_live:-${portal_mac:-?}}），MAC 与配置一致。"
        pm_den="Portal ARP online (${_pt_live:-${portal_mac:-?}}); MAC matches saved config."
    elif [ -n "$_pt_live" ] || [ -n "$portal_mac" ]; then
        pm_status="warn"
        pm_szh="休眠待唤醒"
        pm_sen="Sleeping / Standby"
        pm_dzh="Portal 锁屏休眠不回 ARP 属常态，已记住 MAC（${_pt_live:-$portal_mac}），待唤醒连接验证。"
        pm_den="Portal does not answer ARP while sleeping. Remembered MAC (${_pt_live:-$portal_mac}); will verify on wake."
    else
        pm_status="warn"
        pm_szh="未见 ARP 记录"
        pm_sen="No ARP yet"
        pm_dzh="当前未在 ARP 或 DHCP 租约中找到 ${portal_ip}，请唤醒 Portal 后重试（休眠期属常态）。"
        pm_den="${portal_ip} is not in ARP or DHCP leases yet. Wake PS Portal and retry (normal while sleeping)."
    fi

    # 5. gro_mtu
    _mtu=""
    [ -r "/sys/class/net/$iface/mtu" ] && _mtu=$(tr -cd '0-9' < "/sys/class/net/$iface/mtu" 2>/dev/null || true)
    [ -n "$_mtu" ] || _mtu="?"
    _gro_on="0"
    _gro_info=""
    if which ethtool >/dev/null 2>&1; then
        _ek=$(ethtool -k "$iface" 2>/dev/null || true)
        if [ -n "$_ek" ]; then
            _g1=$(printf '%s\n' "$_ek" | awk '/^generic-receive-offload:/{print $2; exit}')
            _g2=$(printf '%s\n' "$_ek" | awk '/^rx-gro-list:/{print $2; exit}')
            _g3=$(printf '%s\n' "$_ek" | awk '/^large-receive-offload:/{print $2; exit}')
            [ "$_g1" = "on" ] && _gro_on="1" && _gro_info="${_gro_info:+${_gro_info}/}GRO"
            [ "$_g2" = "on" ] && _gro_on="1" && _gro_info="${_gro_info:+${_gro_info}/}GRO-list"
            [ "$_g3" = "on" ] && _gro_on="1" && _gro_info="${_gro_info:+${_gro_info}/}LRO"
        fi
    fi
    if [ "$_gro_on" = "1" ]; then
        gm_status="warn"
        gm_szh="MTU ${_mtu} · ${_gro_info} 开"
        gm_sen="MTU ${_mtu} · ${_gro_info} on"
        gm_dzh="检测到 ${iface} 开启了 ${_gro_info} 合包，可能导致超大 UDP/9296 握手帧无法回写。"
        gm_den="${iface} has ${_gro_info} enabled, which can drop oversized UDP/9296 handshake frames."
    elif [ "$_mtu" != "?" ] && [ "$_mtu" -gt 1500 ] 2>/dev/null; then
        gm_status="warn"
        gm_szh="MTU ${_mtu} (巨帧)"
        gm_sen="MTU ${_mtu} (jumbo)"
        gm_dzh="接口 ${iface} MTU 高于 1500，如出现握手异常请尝试改回 1500。"
        gm_den="Interface ${iface} MTU exceeds 1500; revert to 1500 if handshake fails."
    else
        gm_status="pass"
        if which ethtool >/dev/null 2>&1 && [ -n "${_ek:-}" ]; then
            gm_szh="MTU ${_mtu} · GRO 关"
            gm_sen="MTU ${_mtu} · GRO off"
            gm_dzh="${iface} MTU 正常，未开启 GRO/LRO 合包。"
            gm_den="${iface} MTU is normal with GRO/LRO disabled."
        else
            gm_szh="MTU ${_mtu}"
            gm_sen="MTU ${_mtu}"
            gm_dzh="${iface} MTU=${_mtu}（固件无 ethtool，已跳过 GRO/LRO 细检）。"
            gm_den="${iface} MTU=${_mtu} (ethtool unavailable; GRO/LRO check skipped)."
        fi
    fi

    # 6. ipv6_warn
    v6_status="pass"
    v6_szh="未见 IPv6 风险"
    v6_sen="No IPv6 risk"
    v6_dzh="未检测到 PS5/Portal 使用公网 IPv6 地址。"
    v6_den="No global IPv6 neighbor found for PS5 or Portal."
    _v6_svc=""
    if which nvram >/dev/null 2>&1; then
        _v6_svc=$(nvram get ipv6_service 2>/dev/null | tr -d '\r\n\000 ' || true)
    fi
    _v6_hit=""
    if which ip >/dev/null 2>&1; then
        _v6_out=$(ip -6 neigh show dev "$iface" 2>/dev/null || true)
        if [ -n "$_v6_out" ]; then
            _v6_hit=$(printf '%s\n' "$_v6_out" | awk \
                -v m1="$ps5_mac" -v m2="$portal_mac" -v m3="$_p5_live" -v m4="$_pt_live" '
                {
                    low = tolower($0)
                    if (low ~ /^fe80:/ || low ~ /(failed|incomplete)/) next
                    for (i = 1; i < NF; i++) {
                        if ($i == "lladdr") {
                            lm = tolower($(i+1))
                            if ((m1 != "" && lm == m1) || (m2 != "" && lm == m2) || (m3 != "" && lm == m3) || (m4 != "" && lm == m4)) {
                                print lm
                                exit
                            }
                        }
                    }
                }
            ')
        fi
    fi
    if [ -n "$_v6_hit" ]; then
        v6_status="warn"
        v6_szh="发现设备 IPv6"
        v6_sen="Device IPv6 active"
        v6_dzh="在 ${iface} 发现目标设备（${_v6_hit}）存在全局 IPv6 邻居；码率增强仅处理 IPv4，若不生效请关闭设备或 LAN IPv6。"
        v6_den="Global IPv6 neighbor detected for ${_v6_hit} on ${iface}. Bitrate boost only handles IPv4; disable IPv6 if bypassed."
    elif [ -n "$_v6_svc" ] && [ "$_v6_svc" != "disabled" ]; then
        v6_status="warn"
        v6_szh="LAN IPv6 已开"
        v6_sen="IPv6 enabled"
        v6_dzh="路由器已开启 IPv6（${_v6_svc}），当前暂未命中设备全局 IPv6 邻居；若握手被绕过可关闭 LAN IPv6。"
        v6_den="Router IPv6 is enabled (${_v6_svc}); no device global IPv6 seen yet. Disable LAN IPv6 if handshake is bypassed."
    fi

    if ! awk \
        -v ts="$now_ts" -v ps5ip="$ps5_ip" -v portip="$portal_ip" -v ifc="$iface" -v mode="$cur_mode" \
        -v s1="$rt_status" -v z1="$rt_szh" -v e1="$rt_sen" -v dz1="$rt_dzh" -v de1="$rt_den" \
        -v s2="$hg_status" -v z2="$hg_szh" -v e2="$hg_sen" -v dz2="$hg_dzh" -v de2="$hg_den" \
        -v s3="$pp_status" -v z3="$pp_szh" -v e3="$pp_sen" -v dz3="$pp_dzh" -v de3="$pp_den" \
        -v s4="$pm_status" -v z4="$pm_szh" -v e4="$pm_sen" -v dz4="$pm_dzh" -v de4="$pm_den" \
        -v s5="$gm_status" -v z5="$gm_szh" -v e5="$gm_sen" -v dz5="$gm_dzh" -v de5="$gm_den" \
        -v s6="$v6_status" -v z6="$v6_szh" -v e6="$v6_sen" -v dz6="$v6_dzh" -v de6="$v6_den" '
        function jesc(s) {
            gsub(/\\/, "\\\\", s)
            gsub(/"/, "\\\"", s)
            gsub(/\t/, "\\t", s)
            gsub(/\r|\n/, " ", s)
            gsub(/[\001-\010\013\014\016-\037]/, "", s)
            return s
        }
        function emit(id, st, sz, se, dz, de, comma) {
            printf "{\"id\":\"%s\",\"status\":\"%s\",\"summary_zh\":\"%s\",\"summary_en\":\"%s\",\"detail_zh\":\"%s\",\"detail_en\":\"%s\"}%s",
                jesc(id), jesc(st), jesc(sz), jesc(se), jesc(dz), jesc(de), comma
        }
        BEGIN {
            printf "{\"ok\":true,\"ts\":%.0f,\"config\":{\"ps5_ip\":\"%s\",\"portal_ip\":\"%s\",\"iface\":\"%s\",\"mode\":\"%s\"},\"items\":[",
                ts + 0, jesc(ps5ip), jesc(portip), jesc(ifc), jesc(mode)
            emit("route_topology", s1, z1, e1, dz1, de1, ",")
            emit("host_guard", s2, z2, e2, dz2, de2, ",")
            emit("ps5_probe", s3, z3, e3, dz3, de3, ",")
            emit("portal_mac", s4, z4, e4, dz4, de4, ",")
            emit("gro_mtu", s5, z5, e5, dz5, de5, ",")
            emit("ipv6_warn", s6, z6, e6, dz6, de6, "")
            printf "]}\n"
        }
    ' /dev/null > "$tmp_file" 2>/dev/null; then
        printf '{"ok":false,"ts":%s,"items":[]}\n' "$now_ts" > "$tmp_file"
    fi
    mv -f "$tmp_file" "$out_file"
}

case "${2:-status}" in
    status|1)
        write_status_output
        http_response "ok"
        ;;
    devices|2)
        write_devices_output
        http_response "ok"
        ;;
    diag_static|3)
        write_diag_static_output
        http_response "ok"
        ;;
    *)
        http_response "invalid_action"
        exit 1
        ;;
esac
