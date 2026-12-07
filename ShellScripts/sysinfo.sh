#!/usr/bin/env bash
# Author: VAISHNAVI PANDEY
set -e

echo "System Information Report"
echo "Name: VAISHNAVI PANDEY | Roll number: 2601010146"
echo "Date: $(date)"

echo
echo "CPU:"
sysctl -n machdep.cpu.brand_string
echo "Physical cores: $(sysctl -n hw.physicalcpu)"

echo
echo "Memory:"
sysctl -n hw.memsize | awk '{printf "Total memory: %.0f GB\n", $1/1024/1024/1024}'
vm_stat

echo
echo "Top 3 processes by CPU usage:"
ps -Ao pid,comm,%cpu | sort -k3 -nr | head -4

echo
echo "Report generated successfully."
