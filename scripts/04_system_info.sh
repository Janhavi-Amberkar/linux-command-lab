#!/bin/bash
# Task 4: system information
echo "=== uname -a : system details ==="; uname -a
echo "=== date ==="; date
echo "=== uptime ==="; uptime
echo "=== hostname ==="; hostname
echo "=== df -h : disk space ==="; df -h | head -5
echo "=== free -h : memory ==="; free -h
echo "=== du -sh data : size of data folder ==="; du -sh data
echo "=== ps aux | head -5 : running processes ==="; ps aux | head -5 | cut -c1-90
echo "=== history | tail : last commands (works in an interactive terminal) ==="; echo "(run 'history | tail -5' in your terminal)"
