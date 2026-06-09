#!/bin/bash

echo "================================"
echo " SSH Key Audit"
echo "================================"

find /home -name "authorized_keys" -exec ls -lh {} \;

echo ""
echo "Public Keys:"
find /home -name "*.pub"
