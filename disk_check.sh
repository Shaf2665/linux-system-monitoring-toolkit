#!/bin/bash

# Load configuration
source ./config.env

# Timestamp
TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")

# Get disk usage percentage for root partition
DISK_USAGE=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')

# Decision logic + logging
if [ "$DISK_USAGE" -ge "$DISK_THRESHOLD" ]; then
    MESSAGE="$TIMESTAMP WARNING: High disk usage detected: $DISK_USAGE%"
else
    MESSAGE="$TIMESTAMP OK: Disk usage is normal: $DISK_USAGE%"
fi

# Log and print
echo "$MESSAGE" >> "$LOG_FILE"
echo "$MESSAGE"
