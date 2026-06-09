#!/bin/bash

CONFIG="/etc/ssh/sshd_config"

echo "================================"
echo " SSH Configuration Audit"
echo "================================"

grep "^PermitRootLogin" $CONFIG
grep "^PasswordAuthentication" $CONFIG
grep "^PubkeyAuthentication" $CONFIG
grep "^MaxAuthTries" $CONFIG
grep "^ClientAliveInterval" $CONFIG
grep "^ClientAliveCountMax" $CONFIG
