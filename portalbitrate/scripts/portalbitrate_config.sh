#!/bin/sh

export KSROOT=/koolshare
[ -f "$KSROOT/scripts/base.sh" ] && . "$KSROOT/scripts/base.sh"

ENGINE_BIN="$KSROOT/bin/portal_engine"
PID_FILE="/var/run/syspulse-portal/syspulse_psportal.pid"
STATE_DIR="/tmp/portalbitrate"
STATUS_FILE="$STATE_DIR/status.json"
LOG_FILE="$STATE_DIR/engine.log"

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
    echo "$1" | awk -F. '
        NF != 4 { exit 1 }
        {
            for (i = 1; i <= 4; i++) {
                if ($i !~ /^[0-9]+$/ || $i + 0 < 0 || $i + 0 > 255) exit 1
            }
            a = $1 + 0; b = $2 + 0
            if (a == 0 || a == 127 || a >= 224) exit 1
            if (a == 169 && b == 254) exit 1
        }
        END { exit 0 }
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

write_stopped_status() {
    mkdir -p "$STATE_DIR"
    printf '{"pid":0,"state":"stopped","detail":"已停止","iface":"%s","mode":"%s","bitrate":"%s","ps5_ip":"%s","ps5_mac":"%s","portal_ip":"%s","portal_mac":"%s","guard":"none","updated":%s}\n' \
        "$1" "$2" "$3" "$4" "$5" "$6" "$7" "$(date +%s 2>/dev/null || echo 0)" > "${STATUS_FILE}.tmp"
    mv -f "${STATUS_FILE}.tmp" "$STATUS_FILE"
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

start_engine() {
    mkdir -p "$STATE_DIR" /var/run/syspulse-portal

    iface=$(dbus get portalbitrate_iface)
    [ -n "$iface" ] || iface="br0"
    ps5_ip=$(dbus get portalbitrate_ps5_ip)
    portal_ip=$(dbus get portalbitrate_portal_ip)
    ps5_mac_raw=$(dbus get portalbitrate_ps5_mac)
    portal_mac_raw=$(dbus get portalbitrate_portal_mac)
    bitrate=$(dbus get portalbitrate_bitrate)
    mode=$(dbus get portalbitrate_mode)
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
    case "$mode" in
        compat) engine_mode="compat" ;;
        *) engine_mode="direct" ;;
    esac

    ps5_mac=""
    if [ -n "$ps5_mac_raw" ]; then
        ps5_mac=$(normalize_mac "$ps5_mac_raw" 2>/dev/null || true)
    fi
    portal_mac=""
    if [ -n "$portal_mac_raw" ]; then
        portal_mac=$(normalize_mac "$portal_mac_raw" 2>/dev/null || true)
    fi

    stop_engine

    set -- \
        --interface "$iface" \
        --bitrate "$bitrate" \
        --mode "$engine_mode" \
        --ps5 "$ps5_ip" \
        --portal "$portal_ip" \
        --watch \
        --status-file "$STATUS_FILE" \
        --log-file "$LOG_FILE"
    [ -n "$ps5_mac" ] && set -- "$@" --ps5-mac "$ps5_mac"
    [ -n "$portal_mac" ] && set -- "$@" --portal-mac "$portal_mac"
    [ "$debug" = "1" ] && set -- "$@" --debug

    # 不传递 --parent-pid，并重定向所有描述符，防止 httpdb 等待子进程退出而卡死
    "$ENGINE_BIN" "$@" </dev/null >/dev/null 2>&1 &
    sleep 1

    if get_alive_pid >/dev/null 2>&1; then
        echo "ok"
        return 0
    fi
    echo "start_failed"
    return 1
}

do_restore() {
    iface=$(dbus get portalbitrate_iface)
    [ -n "$iface" ] || iface="br0"
    ps5_ip=$(dbus get portalbitrate_ps5_ip)
    portal_ip=$(dbus get portalbitrate_portal_ip)
    bitrate=$(dbus get portalbitrate_bitrate)
    mode=$(dbus get portalbitrate_mode)
    ps5_mac=$(dbus get portalbitrate_ps5_mac)
    portal_mac=$(dbus get portalbitrate_portal_mac)

    dbus set portalbitrate_enable=0
    stop_engine

    if [ -x "$ENGINE_BIN" ] && is_valid_iface "$iface"; then
        set -- --restore --interface "$iface"
        is_valid_ipv4 "$ps5_ip" && set -- "$@" --ps5 "$ps5_ip"
        is_valid_ipv4 "$portal_ip" && set -- "$@" --portal "$portal_ip"
        "$ENGINE_BIN" "$@" >/dev/null 2>&1 || true
    fi
    write_stopped_status "$iface" "${mode:-direct}" "${bitrate:-100M}" "$ps5_ip" "$ps5_mac" "$portal_ip" "$portal_mac"
}

case "$ACTION" in
    apply)
        if [ "$(dbus get portalbitrate_enable)" = "1" ]; then
            res=$(start_engine || true)
            if [ "$res" != "ok" ]; then
                dbus set portalbitrate_enable=0
            fi
            reply_http "${res:-start_failed}"
        else
            stop_engine
            iface=$(dbus get portalbitrate_iface)
            mode=$(dbus get portalbitrate_mode)
            bitrate=$(dbus get portalbitrate_bitrate)
            ps5_ip=$(dbus get portalbitrate_ps5_ip)
            ps5_mac=$(dbus get portalbitrate_ps5_mac)
            portal_ip=$(dbus get portalbitrate_portal_ip)
            portal_mac=$(dbus get portalbitrate_portal_mac)
            write_stopped_status "${iface:-br0}" "${mode:-direct}" "${bitrate:-100M}" "$ps5_ip" "$ps5_mac" "$portal_ip" "$portal_mac"
            reply_http "ok"
        fi
        ;;
    start|restart)
        dbus set portalbitrate_enable=1
        res=$(start_engine || true)
        reply_http "${res:-start_failed}"
        ;;
    stop)
        dbus set portalbitrate_enable=0
        stop_engine
        iface=$(dbus get portalbitrate_iface)
        mode=$(dbus get portalbitrate_mode)
        bitrate=$(dbus get portalbitrate_bitrate)
        ps5_ip=$(dbus get portalbitrate_ps5_ip)
        ps5_mac=$(dbus get portalbitrate_ps5_mac)
        portal_ip=$(dbus get portalbitrate_portal_ip)
        portal_mac=$(dbus get portalbitrate_portal_mac)
        write_stopped_status "${iface:-br0}" "${mode:-direct}" "${bitrate:-100M}" "$ps5_ip" "$ps5_mac" "$portal_ip" "$portal_mac"
        reply_http "ok"
        ;;
    restore)
        do_restore
        reply_http "ok"
        ;;
    clear_log)
        mkdir -p "$STATE_DIR"
        : > "$LOG_FILE"
        reply_http "ok"
        ;;
    start_nat)
        if [ "$(dbus get portalbitrate_enable)" = "1" ]; then
            pid=$(get_alive_pid 2>/dev/null || true)
            if [ -n "$pid" ]; then
                kill -USR1 "$pid" 2>/dev/null || true
            else
                (start_engine >/dev/null 2>&1 &)
            fi
        fi
        ;;
    *)
        reply_http "invalid_action"
        exit 1
        ;;
esac
