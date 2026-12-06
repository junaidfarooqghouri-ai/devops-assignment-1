#!/bin/bash

URL="http://localhost"

STATUS=$(curl -s -o /dev/null -w "%{http_code}" --max-time 10 "$URL")

if [ "$STATUS" = "200" ]; then
    echo "OK"
    exit 0
else
    echo "FAIL: $STATUS"
    exit 1
fi
