#!/bin/bash
# Task 2: analyse sales.csv using text-processing commands
F=data/sales.csv
echo "=== head -5 : first 5 lines ==="; head -5 $F
echo "=== tail -3 : last 3 lines ==="; tail -3 $F
echo "=== wc -l : number of lines ==="; wc -l < $F
echo "=== cut -d, -f3 | sort | uniq -c : orders per region ==="; tail -n +2 $F | cut -d, -f3 | sort | uniq -c
echo "=== grep Laptop : only laptop orders ==="; grep "Laptop" $F
echo "=== grep -c Pune : count Pune orders ==="; grep -c "Pune" $F
echo "=== sort -t, -k5 -n -r | head -3 : top 3 by quantity ==="; tail -n +2 $F | sort -t, -k5 -n -r | head -3
echo "=== awk : total revenue (quantity x price) ==="; awk -F, 'NR>1 {sum += $5*$6} END {print "Total revenue: Rs.", sum}' $F
echo "=== awk : revenue by region ==="; awk -F, 'NR>1 {r[$3] += $5*$6} END {for (k in r) print k, r[k]}' $F | sort
echo "=== sed : replace Ratnagiri with RTN (display only) ==="; sed 's/Ratnagiri/RTN/' $F | head -5
echo "=== save result to a file with > ==="; awk -F, 'NR>1 {r[$3] += $5*$6} END {for (k in r) print k","r[k]}' $F | sort > outputs/revenue_by_region.csv; cat outputs/revenue_by_region.csv
