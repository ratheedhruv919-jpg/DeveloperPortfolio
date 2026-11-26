#!/usr/bin/env bash
# Author: Dhruv Rathee
# Description: Prints a formatted Linux system information report.

set -euo pipefail

NAME="Dhruv Rathee"
ROLL_NO="BTECH-AIML-C"
NOW=$(date "+%Y-%m-%d %H:%M:%S %Z")

CPU_MODEL=$(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')
CPU_CORES=$(lscpu | awk -F: '/^CPU\(s\):/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')

MEM_TOTAL=$(free -h | awk '/^Mem:/ {print $2}')
MEM_USED=$(free -h | awk '/^Mem:/ {print $3}')

echo "============================================================"
echo "Name: $NAME | Roll No: $ROLL_NO | Date: $NOW"
echo "============================================================"
echo "CPU Model : ${CPU_MODEL:-N/A}"
echo "CPU Cores : ${CPU_CORES:-N/A}"
echo "Memory    : Used $MEM_USED / Total $MEM_TOTAL"
echo ""
echo "Top 3 Processes by CPU Usage:"
ps -eo pid,ppid,cmd,%cpu --sort=-%cpu | head -n 4
echo "============================================================"
echo "Report generated successfully."
