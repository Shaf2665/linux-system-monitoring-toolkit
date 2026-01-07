#!/bin/bash

echo "*****************************"
echo "Starting System Health Checks"
echo "*****************************"

./cpu_check.sh
./memory_check.sh
./disk_check.sh
./service_check.sh

echo "*********************"
echo "All checks completed."
echo "*********************"
