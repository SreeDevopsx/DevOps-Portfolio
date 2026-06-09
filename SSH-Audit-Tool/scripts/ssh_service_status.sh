#!/bin/bash

echo "================================"
echo " SSH Service Status Check"
echo "================================"

systemctl is-active ssh

echo ""
echo "SSH Listening Ports:"
ss -tulnp | grep sshd

echo ""
echo "SSH Process Information:"
ps aux | grep sshd | grep -v grep
