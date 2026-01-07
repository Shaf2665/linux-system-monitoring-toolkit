#!/bin/bash

# Load configuration
source ./config.env


# Timestamp
TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")

# Get memory usage values
MEM_USED=$(free -m | awk '/Mem:/ {print $3}')
MEM_TOTAL=$(free -m | awk '/Mem:/ {print $2}')

# Calculate memory usage percentage
MEM_USAGE=$((MEM_USED * 100 /MEM_TOTAL))

# Decision logic + logging
if [ "$MEM_USAGE" -ge "$MEMORY_THRESHOLD" ]; then
   MESSAGE="$TIMESTAMP WARNING: High memory usage detected: $MEM_USAGE%"
else
   MESSAGE="$TIMESTAMP OK: Memory usage is normal: $MEM_USAGE%"
fi

# Log and print
echo "$MESSAGE" >> "$LOG_FILE"
echo "$MESSAGE"
