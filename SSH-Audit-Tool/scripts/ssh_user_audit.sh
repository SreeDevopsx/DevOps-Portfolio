#!/bin/bash

echo "================================"
echo " SSH User Audit"
echo "================================"

awk -F: '$7 ~ /bash|sh/ {print $1}' /etc/passwd

echo ""
echo "Users with SSH directories:"
find /home -name ".ssh" -type d

echo ""
echo "Recently logged-in users:"
last -a | head -10
