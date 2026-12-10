#!/bin/bash
# Author: Arjun
# Description: Prints a formatted system information report

NAME="Arjun"
ROLL="2601010326"
OS=$(uname -s)

echo "=============================================="
echo " System Report | $NAME | Roll No: $ROLL"
echo " Date: $(date)"
echo "=============================================="

echo ""
echo "--- CPU ---"
if [ "$OS" = "Linux" ]; then
  echo "Model: $(lscpu | grep 'Model name' | sed 's/Model name:[ ]*//')"
  echo "Cores: $(nproc)"
else
  echo "Model: $(sysctl -n machdep.cpu.brand_string)"
  echo "Cores: $(sysctl -n hw.ncpu)"
fi

echo ""
echo "--- Memory ---"
if [ "$OS" = "Linux" ]; then
  free -h | awk 'NR==2 {print "Total: " $2 "  Used: " $3}'
else
  TOTAL=$(( $(sysctl -n hw.memsize) / 1024 / 1024 / 1024 ))
  top -l 1 | grep PhysMem | awk -v total="${TOTAL}G" '{print "Total: " total "  Used: " $2}'
fi

echo ""
echo "--- Top 3 Processes by CPU ---"
ps aux | sort -nrk 3,3 | head -3 | awk '{print "User: " $1 "  CPU: " $3 "%  Command: " $11}'

echo ""
echo "=============================================="
echo "Report generated successfully."
