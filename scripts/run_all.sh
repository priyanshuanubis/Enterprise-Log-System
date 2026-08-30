#!/bin/bash
echo "Running log analysis..."
awk '{print $1}' data/nginx_logs | sort | uniq -c | sort -nr > outputs/nginx_top_ips.txt
grep "404" data/nginx_logs > outputs/nginx_404_errors.txt
awk '{print $1}' data/Apache_2k.log | sort | uniq -c | sort -nr > outputs/apache_top_ips.txt

echo "Processing datasets..."
awk -F, 'NR>1 {sum+=$1} END {print "Revenue:", sum}' data/tips.csv > outputs/revenue.txt
awk -F, 'NR>1 {sum+=$2; count++} END {print "Avg Tip:", sum/count}' data/tips.csv > outputs/avg_tip.txt

echo "Done!"
