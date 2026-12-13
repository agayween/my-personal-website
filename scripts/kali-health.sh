#!/usr/bin/env bash

echo "======================================"
echo "       KALI LIVE SYSTEM HEALTH"
echo "======================================"
echo "Date: $(date)"
echo

read -r total available < <(free -b | awk '/^Mem:/ {print $2, $7}')
mem_percent=$((available * 100 / total))

echo "Available RAM: ${mem_percent}%"

if (( mem_percent < 10 )); then
    echo "CRITICAL: Very low available RAM"
elif (( mem_percent < 20 )); then
    echo "CAUTION: Available RAM is low"
else
    echo "NORMAL: Memory availability is healthy"
fi

echo

cores=$(nproc)
load=$(awk '{print $1}' /proc/loadavg)

echo "Logical CPUs: $cores"
echo "One-minute load: $load"

awk -v avg_load="$load" -v cores="$cores" 'BEGIN {
    ratio = avg_load / cores
    printf "Load per CPU: %.2f\n", ratio
    if (ratio >= 2) print "CRITICAL: High system load"
    else if (ratio >= 1) print "CAUTION: Elevated system load"
    else print "NORMAL: System load is within baseline"
}'

echo

disk=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')
echo "Root filesystem usage: ${disk}%"

if (( disk >= 90 )); then
    echo "CRITICAL: Filesystem nearly full"
elif (( disk >= 80 )); then
    echo "CAUTION: Filesystem usage is high"
else
    echo "NORMAL: Filesystem space is available"
fi

echo
swap=$(free -b | awk '/^Swap:/ {print $2}')

if (( swap == 0 )); then
    echo "NOTICE: No swap configured"
else
    echo "Swap: $(free -h | awk '/^Swap:/ {print $2}')"
fi

echo
echo "Running processes: $(ps -e --no-headers | wc -l)"
echo "Top 5 memory-consuming processes:"
ps -eo pid,comm,%mem,%cpu --sort=-%mem | head -6

echo
echo "============= CHECK COMPLETE ============="
