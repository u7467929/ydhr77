#!/bin/bash

INTERFACE="eth0"
LOG_FILE="/var/log/arp_daemon.log"
INTERVAL=60

while true; do
    echo "$(date '+%F %T') ARP for $INTERFACE:" >> "$LOG_FILE"
    ip neigh show dev "$INTERFACE" >> "$LOG_FILE" 2>&1
    echo "__________" >> "$LOG_FILE"
    sleep "$INTERVAL"
done
