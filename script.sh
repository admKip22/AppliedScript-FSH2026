#!/bin/bash
clear
RED='\e[31m'
BLUE='\e[34m'
GREEN='\e[32m'

echo -e "${BLUE}*=========================*"
echo "RECON SCRIPT - LINUX"
echo "User: $USER | Date: $(date '+%Y-%m-%d %H:%M:%S')"
echo -e "*=========================*${XX}"

echo -e "\n${GREEN}[+] SYSTEM INFORMATION (OS & Kernel)${XX}"
uname -a

echo ""
echo "*========================*"

echo -e "\n${GREEN}[+] HARDWARE (CPU & RAM)${XX}"
lscpu | grep "Model name" | sed 's/Model name:\s*/CPU: /'
free -h | awk '/^Mem:/ {print "RAM: " $3 " used, of total " $2}'
