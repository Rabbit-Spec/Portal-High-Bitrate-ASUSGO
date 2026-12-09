#!/bin/sh

case "$1" in
    ''|*[!0-9]*) exit 1 ;;
esac
[ "${#1}" -le 8 ] || exit 1

export KSROOT=/koolshare
. "$KSROOT/scripts/base.sh"

mkdir -p /tmp/upload /tmp/portalbitrate

PID_FILE="/var/run/syspulse-portal/syspulse_psportal.pid"
STATUS_FILE="/tmp/portalbitrate/status.json"
LOG_FILE="/tmp/portalbitrate/engine.log"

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
    tmp_file="${out_file}.tmp"

    alive_pid=$(get_alive_pid 2>/dev/null || true)
    [ -n "$alive_pid" ] || alive_pid=0

    bridge_nf="0"
    if [ -r /proc/sys/net/bridge/bridge-nf-call-iptables ]; then
        bridge_nf=$(tr -cd '0-9' < /proc/sys/net/bridge/bridge-nf-call-iptables 2>/dev/null)
        [ -n "$bridge_nf" ] || bridge_nf="0"
    fi

    enable=$(dbus get portalbitrate_enable)
    iface=$(dbus get portalbitrate_iface)
    bitrate=$(dbus get portalbitrate_bitrate)
    mode=$(dbus get portalbitrate_mode)
    ps5_ip=$(dbus get portalbitrate_ps5_ip)
    ps5_mac=$(dbus get portalbitrate_ps5_mac)
    portal_ip=$(dbus get portalbitrate_portal_ip)
    portal_mac=$(dbus get portalbitrate_portal_mac)
    debug=$(dbus get portalbitrate_debug)
    mod_ver=$(dbus get softcenter_module_portalbitrate_version)

    log_src="/dev/null"
    [ -r "$LOG_FILE" ] && log_src="$LOG_FILE"

    tail -n 80 "$log_src" 2>/dev/null | awk \
        -v pid="$alive_pid" \
        -v bnf="$bridge_nf" \
        -v en="${enable:-0}" \
        -v ifc="${iface:-br0}" \
        -v br="${bitrate:-100M}" \
        -v md="${mode:-direct}" \
        -v ps5ip="$ps5_ip" \
        -v ps5mac="$ps5_mac" \
        -v portip="$portal_ip" \
        -v portmac="$portal_mac" \
        -v dbg="${debug:-0}" \
        -v ver="${mod_ver:-0.0.1}" \
        -v status_path="$STATUS_FILE" '
        function jesc(s) {
            gsub(/\\/, "\\\\", s)
            gsub(/"/, "\\\"", s)
            gsub(/\t/, "\\t", s)
            gsub(/\r/, "", s)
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

            printf "{\"alive_pid\":%d,\"running\":%s,\"bridge_nf_iptables\":%d,\"version\":\"%s\",",
                pid, (pid > 0 ? "true" : "false"), bnf, jesc(ver)
            printf "\"config\":{\"enable\":\"%s\",\"iface\":\"%s\",\"bitrate\":\"%s\",\"mode\":\"%s\",\"ps5_ip\":\"%s\",\"ps5_mac\":\"%s\",\"portal_ip\":\"%s\",\"portal_mac\":\"%s\",\"debug\":\"%s\"},",
                jesc(en), jesc(ifc), jesc(br), jesc(md), jesc(ps5ip), jesc(ps5mac), jesc(portip), jesc(portmac), jesc(dbg)
            printf "\"engine\":%s,\"log\":\"", eng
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
    tmp_file="${out_file}.tmp"

    ifaces_list=""
    for p in /sys/class/net/*; do
        [ -d "$p" ] || continue
        name=${p##*/}
        case "$name" in
            lo|tun*|tap*|wg*|ppp*|veth*|docker*|sit*|gre*|ifb*|teql*|ip6*|spu*|bcmsw*|bond*) continue ;;
        esac
        oper=$(cat "$p/operstate" 2>/dev/null || echo "")
        [ "$oper" = "down" ] && continue
        ip_cidr=$(ip -4 addr show dev "$name" 2>/dev/null | awk '/inet /{print $2; exit}')
        if [ -z "$ip_cidr" ]; then
            ip_cidr=$(ifconfig "$name" 2>/dev/null | awk '/inet addr:/{sub(/^addr:/, "", $2); print $2; exit}')
        fi
        [ -n "$ip_cidr" ] || continue
        ifaces_list="${ifaces_list}${name}|${ip_cidr};"
    done

    lease_file="/dev/null"
    [ -r /var/lib/misc/dnsmasq.leases ] && lease_file="/var/lib/misc/dnsmasq.leases"
    arp_file="/dev/null"
    [ -r /proc/net/arp ] && arp_file="/proc/net/arp"

    if ! awk -v ifaces_raw="$ifaces_list" '
        function jesc(s) {
            gsub(/\\/, "\\\\", s)
            gsub(/"/, "\\\"", s)
            gsub(/\r|\n/, " ", s)
            return s
        }
        function is_non_handheld(name,    low) {
            low = tolower(name)
            if (index(low, "portal") > 0) return 0
            if (low ~ /(bravia|xperia|walkman|alpha|ilce-|soundbar|ht-a|ht-s|ht-g|ht-z|str-|wh-1000|wf-1000|xr-|kd-|kdl-|psvr|speaker|srs-|vpl-)/) return 1
            if (index(low, "tv") > 0 && index(low, "ps") == 0) return 1
            return 0
        }
        BEGIN {
            split("98:fa:2e a8:47:4a d4:4b:5e", p_arr, " ")
            for (i in p_arr) portal_oui[p_arr[i]] = 1

            split("00:04:1f 00:13:15 00:15:c1 00:19:c5 00:1d:0d 00:1f:a7 00:22:a6 00:24:8d 00:d9:d1 00:e4:21 04:f7:78 0c:70:43 0c:fe:45 28:0d:fc 28:40:dd 2c:9e:00 2c:cc:44 50:b0:3b 54:e6:fd 5c:84:3c 5c:96:66 68:28:6c 70:66:2a 70:9e:29 78:c8:81 78:e0:4d 84:e6:57 90:47:48 98:fa:2e 9c:37:cb a8:47:4a a8:e3:ee b4:0a:d8 b4:1f:4d bc:33:29 bc:60:a7 c0:15:1b c8:4a:a0 c8:63:f1 d4:4b:5e d4:f7:d5 e8:6e:3a ec:74:8c f4:64:12 f8:46:1c f8:d0:ac fc:0f:e6 fc:ca:40", s_arr, " ")
            for (i in s_arr) sie_oui[s_arr[i]] = 1

            split("00:01:4a 00:0a:d9 00:0e:07 00:0f:de 00:12:ee 00:13:a9 00:16:20 00:16:b8 00:18:13 00:19:63 00:1a:75 00:1a:80 00:1b:59 00:1c:a4 00:1d:28 00:1d:ba 00:1e:45 00:1e:dc 00:1f:e4 00:21:9e 00:22:98 00:23:45 00:23:f1 00:24:be 00:24:ef 00:25:e7 00:eb:2d 04:5d:4b 08:00:46 10:4f:a8 14:3f:a6 18:00:2d 1c:7b:21 20:54:76 24:21:ab 28:3f:69 2c:97:ed 30:17:c8 30:39:26 30:75:12 30:a8:db 30:f9:ed 38:18:4c 38:78:62 3c:01:ef 3c:07:71 3c:38:f4 40:16:7e 40:2b:a1 40:40:a7 40:b8:37 44:74:6c 44:d4:e0 4c:21:d0 50:12:5c 54:26:3d 54:42:49 54:53:ed 58:17:0c 58:18:62 58:48:22 5c:b5:24 68:76:4f 6c:0e:0d 6c:23:b9 6c:b2:27 70:26:05 78:84:3c 80:99:e7 84:00:d2 84:20:96 84:8e:df 84:c7:ea 84:e0:f4 88:c9:e8 8c:64:22 90:c1:15 94:ce:2c 94:db:56 9c:5c:f9 a0:e4:53 ac:80:0a ac:9b:0a b4:52:7d b4:52:7e b8:f9:34 bc:6e:64 c4:3a:be cc:98:8b cc:de:80 d0:51:62 d4:38:9c d8:d4:3c e0:63:e5 e8:9e:b4 f0:bf:97 f8:4e:17 fc:f1:52", y_arr, " ")
            for (i in y_arr) sony_oui[y_arr[i]] = 1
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
            if (dev ~ /^(lo|tun|tap|wg|ppp|veth|docker)/) next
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
                mac = (arp_mac[ip] != "" ? arp_mac[ip] : lease_mac[ip])
                if (mac == "") continue
                online = (arp_mac[ip] != "" ? "true" : "false")
                host = lease_host[ip]
                dev = arp_dev[ip]
                pfx = substr(mac, 1, 8)
                hint = ""
                if (!is_non_handheld(host)) {
                    if (pfx in portal_oui) hint = "portal"
                    else if (pfx in sie_oui) hint = "sie"
                    else if (pfx in sony_oui) hint = "sony"
                }
                if (!first_dev) printf ","
                first_dev = 0
                printf "{\"ip\":\"%s\",\"mac\":\"%s\",\"name\":\"%s\",\"iface\":\"%s\",\"hint\":\"%s\",\"online\":%s}",
                    jesc(ip), jesc(mac), jesc(host), jesc(dev), jesc(hint), online
            }
            printf "]}\n"
        }
    ' "$lease_file" "$arp_file" > "$tmp_file" 2>/dev/null; then
        printf '{"interfaces":[],"devices":[]}\n' > "$tmp_file"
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
    *)
        http_response "invalid_action"
        exit 1
        ;;
esac
