#!/bin/bash

echo "Total CPU usage"
cpu_idle=$(top -bn1 | grep "Cpu(s)" | sed 's/.*, *\([0-9.]*\) id.*/\1/')
awk -v idle="$cpu_idle" 'BEGIN {printf "%.1f%%\n", 100 - idle}'
echo

echo "Memory"
free -m | awk '/Mem:/ {
  printf "Used: %d MB (%.1f%%)\nFree: %d MB (%.1f%%)\n", $3, $3/$2*100, $4, $4/$2*100
}'
echo

echo "Disk Usage"
df -h --total | awk '/^total/ {print "Used: " $3 " (" $5 ")"; print "Free: " $4}'
echo

echo "Top 5 processes by CPU"
ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -6
echo

echo "Top 5 processes by memory"
ps -eo pid,comm,%cpu,%mem --sort=-%mem | head -6
echo

echo "OS version"
grep PRETTY_NAME /etc/os-release | cut -d= -f2 | tr -d '"'
echo

echo "uptime"
uptime -p
echo

echo "Load average"
awk '{print $1, $2, $3}' /proc/loadavg
echo

echo "Logged-in users"
who
echo

echo "Failed logins"
journalctl -q _COMM=sshd 2>/dev/null | grep -c "Failed password"