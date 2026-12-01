#!/bin/bash
echo "SYSTEM HEALTH REPORT $(date +%Y-%m-%d)"
grep -m1 "model name" /proc/cpuinfo | cut -d':' -f2 | xargs
free -h | awk 'NR==2{printf "Memory Used: %s / Total: %s\n", $3, $2}'
df -h / | awk 'NR==2{printf "Disk Used: %s / %s (%s)\n", $3, $2, $5}'
uptime
