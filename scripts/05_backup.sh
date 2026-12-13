#!/bin/bash
# Task 5: find, backup with tar, and cron
echo "=== find : all .csv files ==="; find . -name "*.csv"
echo "=== find : all .sh files ==="; find . -name "*.sh" | sort
mkdir -p backup
echo "=== tar -czf : compress data folder ==="; tar -czf backup/data_backup.tar.gz data; ls -lh backup
echo "=== tar -tzf : see what is inside the backup ==="; tar -tzf backup/data_backup.tar.gz
echo "=== cron example (add with: crontab -e) ==="
echo "0 18 * * * cd ~/linux-command-lab && ./scripts/05_backup.sh   # every day at 6 PM"
