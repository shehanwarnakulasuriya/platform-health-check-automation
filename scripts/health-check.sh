#!/bin/bash

REPORT_FILE="reports/health-report-$(date +%Y%m%d-%H%M%S).txt"

echo "===== Platform Health Check Report =====" | tee "$REPORT_FILE"
echo "Generated at: $(date)" | tee -a "$REPORT_FILE"
echo "" | tee -a "$REPORT_FILE"

echo "===== Disk Usage =====" | tee -a "$REPORT_FILE"
df -h | tee -a "$REPORT_FILE"
echo "" | tee -a "$REPORT_FILE"

echo "===== Memory Usage =====" | tee -a "$REPORT_FILE"
free -h | tee -a "$REPORT_FILE"
echo "" | tee -a "$REPORT_FILE"

echo "===== Top CPU Processes =====" | tee -a "$REPORT_FILE"
ps aux --sort=-%cpu | head -10 | tee -a "$REPORT_FILE"
echo "" | tee -a "$REPORT_FILE"

echo "===== Network Health Check =====" | tee -a "$REPORT_FILE"
curl -I https://example.com | tee -a "$REPORT_FILE"
echo "" | tee -a "$REPORT_FILE"

echo "Report saved to: $REPORT_FILE"
