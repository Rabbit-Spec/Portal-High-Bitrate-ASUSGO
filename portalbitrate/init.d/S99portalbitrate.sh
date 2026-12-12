#!/bin/sh

export KSROOT=/koolshare
[ -f "$KSROOT/scripts/base.sh" ] && . "$KSROOT/scripts/base.sh"

case "${1:-start}" in
    start)
        if [ "$(dbus get portalbitrate_enable)" = "1" ]; then
            "$KSROOT/scripts/portalbitrate_config.sh" start
        fi
        ;;
    stop)
        "$KSROOT/scripts/portalbitrate_config.sh" stop
        ;;
    restart)
        "$KSROOT/scripts/portalbitrate_config.sh" restart
        ;;
    start_nat)
        "$KSROOT/scripts/portalbitrate_config.sh" start_nat
        ;;
    *)
        exit 0
        ;;
esac
