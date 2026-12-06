#!/bin/bash

HOST=$(hostname)
TODAY=$(date +%Y-%m-%d)

echo "===== System Report ====="
echo "Hostname: $HOST"
echo "Date: $TODAY"
echo "Current User: $(whoami)"

echo "Disk Usage:"
df -h /
