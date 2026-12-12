#!/bin/bash

# Linux System Information Report

echo "================================================="
echo "               LINUX SYSTEM REPORT               "
echo "================================================="


echo ""
echo "Hostname:"
hostname

echo ""
echo "Current Date and Time: "
date

echo ""
echo "System Uptime: "
uptime

echo ""
echo "Disk Usage: "
df -h /

echo ""
echo "Memory Information: "
awk '/MemTotal/ {print "Total Memory: " $2/1024 " MB"} /proc/meminfo

echo ""
echo "=========================================="
echo "             REPORT COMPLETED             "
echo "=========================================="
