#!/bin/sh

[ -f /etc/environment ] && source /etc/environment

ulimit -c ${ULIMIT_CONFIGURATION:-0}

start() {
    # sleep workaround to let the agent start and handle the device-info correctly
    sleep 3
    /usr/lib/prplprobe/collectors/prplprobe-deviceinfo-collector &
    sleep 7
}

stop() {
    kill $(pidof prplprobe-deviceinfo-collector)
}

case $1 in
    start|boot)
        start
        ;;
    stop|shutdown)
        stop
        ;;
    restart)
        $0 stop
        $0 start
        ;;
    debuginfo)
        echo "TODO debuginfo prlprobe-deviceinfo-collector"
        ;;
    log)
        echo "TODO log prplprobe-deviceinfo-collector"
        ;;
    *)
        echo "Usage : $0 [start|boot|stop|shutdown|restart|debuginfo|log]"
        ;;
esac
