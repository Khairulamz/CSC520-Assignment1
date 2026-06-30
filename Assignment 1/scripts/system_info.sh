#!/bin/bash

echo "Welcome, Khairul Amzar"
echo "===================="
date
echo ""

echo "Disk Usage:"
df -h

echo ""
echo "Memory Usage:"
free -h

echo ""
echo "Top 5 Processes:"
ps aux --sort=-%cpu | head -6

LOGFILE=~/linux_assignment/logs/system_log_$(date +%Y%m%d).log

{
echo "System Log"
date
df -h
free -h
ps aux --sort=-%cpu | head -6
} > $LOGFILE

echo ""
echo "Log saved to $LOGFILE"
