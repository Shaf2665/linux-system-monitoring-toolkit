#!/bin/bash

# Load configuration
source ./config.env

# Timestamp
TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")

# Get CPU idle percentage (WSL-safe)
CPU_IDLE=$(top -bn1 | grep "%Cpu" | sed 's/,//g' | awk '{print $8}')

# Guard 1: CPU_IDLE must exist
if [ -z "$CPU_IDLE" ]; then
    MESSAGE="$TIMESTAMP ERROR: Unable to read CPU idle value"
    echo "$MESSAGE" >> "$LOG_FILE"
    echo "$MESSAGE"
    exit 0
fi

# Calculate CPU usage
CPU_USAGE=$(echo "100 - $CPU_IDLE" | bc | cut -d'.' -f1)

# Guard 2: CPU_USAGE must be a number
if ! [[ "$CPU_USAGE" =~ ^[0-9]+$ ]]; then
    MESSAGE="$TIMESTAMP ERROR: Invalid CPU usage value: '$CPU_USAGE'"
    echo "$MESSAGE" >> "$LOG_FILE"
    echo "$MESSAGE"
    exit 0
fi

# Decision logic
if [ "$CPU_USAGE" -ge "$CPU_THRESHOLD" ]; then
    MESSAGE="$TIMESTAMP WARNING: High CPU usage detected: $CPU_USAGE%"
else
    MESSAGE="$TIMESTAMP OK: CPU usage is normal: $CPU_USAGE%"
fi

# Log and print
echo "$MESSAGE" >> "$LOG_FILE"
echo "$MESSAGE"

