#!/bin/bash


#Mini Vulnerability Scanner
#Author:David Johnson
#Date:$20/08/2025
#Description: Run multiple nmap scans against a target and saves reports

TARGET=$1
REPORT_DIR=~/vuln-scanning-lab/reports/$(date +%Y%m%d_%H%M%S)

#Make report directory
mkdir -p $REPORT_DIR

echo "[*] starting scans against $TARGET"
echo "[*] Reports will be saved in $REPORT_DIR"

#1. Basic Port San
echo "[*] Running basic port scan..."
nmap -p- $TARGET -oN $REPORT_DIR/basic_scan.txt

#2. Service & Version Detection
echo "[*] Running service & version detection..."
nmap -sV $TARGET -oN $REPORT_DIR/service_version.txt

#3. OS Detection 
echo "[*] Running OS detection..."
nmap -O $TARGET -oN $REPORT_DIR/os_detection.txt

#4. Vulnerability Scan
echo "[*] Running vulnerability scripts..."
nmap -script vuln $TARGET -oN $REPORT_DIR/vuln_scan.txt

#5.Aggressive Scan
echo "[*] Running aggressive scan..."
nmap -A $TARGET -oN $REPORT_DIR/aggressive_scan.txt

echo "[*] All scans complete. Reports saved in: $REPORT__DIR"
