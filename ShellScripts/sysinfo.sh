#!/bin/bash

echo "================================"
echo "System Information Report"
echo "Name: Ankit Khandagale"
echo "Roll Number: 2601730408"
echo "Date: $(date)"
echo "================================"

echo "CPU Information:"
lscpu | grep -E 'Model name|^CPU\(s\):'

echo ""
echo "Memory Information:"
free -h | awk '/Mem:/ {
    print "Total RAM:", $2
    print "Used RAM:", $3
}'

echo ""
echo "Top 3 Processes by CPU:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4

echo ""
echo "Report generated successfully."
