#!/bin/bash
# ===========================================
# ICT171 Cloud Project - Server Monitor Script
# Student: Katipe Arachchige Vidusha Damsara Priya Gunawardhana
# Student ID: 35893026
# ===========================================
# PURPOSE:
# This script monitors and displays the current status
# of the CyberAware cloud server. It shows system uptime,
# disk usage, memory usage and Apache web server status.
# This is useful for quickly checking server health
# without logging into the Azure portal.
# ===========================================

echo "========================================"
echo "   CyberAware Server Status Report"
echo "   Student ID: 35893026"
echo "   Date: $(date)"
echo "========================================"
echo ""

echo "--- SERVER UPTIME ---"
uptime
echo ""

echo "--- DISK USAGE ---"
df -h /
echo ""

echo "--- MEMORY USAGE ---"
free -h
echo ""

echo "--- APACHE WEB SERVER STATUS ---"
systemctl is-active apache2
echo ""

echo "--- WEBSITE DETAILS ---"
echo "IP Address : 20.70.178.222"
echo "Domain     : cyberaware.mooo.com"
echo "Status     : $(curl -s -o /dev/null -w '%{http_code}' http://localhost)"
echo ""
echo "========================================"
echo "   End of Report"
echo "========================================"
