#!/bin/bash
clear
RED='\e[31m'
BLUE='\e[34m'
GREEN='\e[32m'
YELLOW='\e[33m'

echo -e "${BLUE}*=========================*"
echo ""
echo "RECON SCRIPT - LINUX"
echo "User: $USER | Date: $(date '+%Y-%m-%d %H:%M:%S')"
echo ""
echo -e "*=========================*"

echo -e "\n${GREEN}[+] SYSTEM INFORMATION (OS & Kernel)"
echo ""
uname -a

echo ""
echo "*========================*"

echo -e "\n${RED}[+] HARDWARE"
echo ""

lscpu | grep "Model name" | sed 's/Model name:\s*/CPU: /'
free -h | awk '/^Mem:/ {print "RAM: " $3 " used, of total " $2}'
echo ""
lspci | cut -d' ' -f2- | grep -i -E "vga|ethernet|audio" | column -t -s ':'

echo ""
echo "*========================*"
echo ""

echo -e "${YELLOW}[+] NETWORK"
echo ""

echo "IP: $(hostname -I)"
echo "L2 Network interface: $(ip link show eth0)"
echo "Default gateway: $(ip route | grep "default")"

echo ""
echo "*========================*"
