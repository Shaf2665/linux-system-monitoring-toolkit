#!/bin/bash

# Load configuration
source ./config.env

# Timestamp
TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")

for SERVICE in $SERVICES
do
    systemctl is-active --quiet "$SERVICE"

    if [ $? -ne 0 ]; then
        MESSAGE="$TIMESTAMP ALERT: Service $SERVICE is NOT running"
    else
        MESSAGE="$TIMESTAMP OK: Service $SERVICE is running"
    fi

    echo "$MESSAGE" >> "$LOG_FILE"
    echo "$MESSAGE"
done

