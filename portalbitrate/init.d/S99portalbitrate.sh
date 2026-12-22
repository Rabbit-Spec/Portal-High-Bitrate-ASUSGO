#!/bin/sh

export KSROOT=/koolshare
export PATH="$KSROOT/bin:$PATH"
[ -f "$KSROOT/scripts/base.sh" ] && . "$KSROOT/scripts/base.sh"

case "${1:-start}" in
    stop)
        "$KSROOT/scripts/portalbitrate_config.sh" stop
        ;;
    restart)
        "$KSROOT/scripts/portalbitrate_config.sh" restart
        ;;
    start_nat)
        "$KSROOT/scripts/portalbitrate_config.sh" start_nat
        ;;
    start|*)
        "$KSROOT/scripts/portalbitrate_config.sh" boot_start
        ;;
esac
