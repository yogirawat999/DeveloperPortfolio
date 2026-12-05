#!/usr/bin/env bash
# Author: Yogi Rawat, Roll No: YOUR_ROLL_NUMBER

set -euo pipefail

echo "======================================"
echo "System Information Report"
echo "Name: Yogi Rawat"
echo "Roll number: 2601730148"
echo "Date: $(date)"
echo "======================================"

echo
echo "CPU:"
CPU_MODEL=$(lscpu | awk -F: '/Model name/ {sub(/^[ \t]+/, "", $2); print $2; exit}')
PHYSICAL_CORES=$(lscpu -p=CORE,SOCKET | grep -v '^#' | sort -u | wc -l)
echo "Model: $CPU_MODEL"
echo "Physical cores: $PHYSICAL_CORES"
echo "Logical CPUs: $(nproc)"

echo
echo "Memory:"
free -h | awk '/^Mem:/ {printf "Total: %s | Used: %s | Available: %s\n", $2, $3, $7}'

echo
echo "Top 3 processes by CPU usage:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -4

echo
echo "Report generated successfully."
