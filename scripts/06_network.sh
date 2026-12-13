#!/bin/bash
# Task 6: networking basics (needs internet; some may fail on a restricted network)
echo "=== hostname -I / ip a : IP address ==="; hostname -I 2>/dev/null || ip a | head -10
echo "=== ping -c 2 : check connection ==="; ping -c 2 8.8.8.8 2>&1 | tail -3
echo "=== curl -I : check a website header ==="; curl -sI --max-time 5 https://example.com 2>&1 | head -3
echo "=== wget : download a file ==="; echo "(example: wget https://example.com -O outputs/example.html)"
