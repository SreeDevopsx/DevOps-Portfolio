#!/bin/bash

REPORT="ssh_audit_report_$(date +%F).txt"

{
echo "SSH AUDIT REPORT"
echo "Generated on: $(date)"
echo ""

bash ssh_service_status.sh

echo ""
echo "--------------------------------"

bash ssh_config_audit.sh

echo ""
echo "--------------------------------"

bash ssh_user_audit.sh

echo ""
echo "--------------------------------"

bash ssh_key_audit.sh

} > "$REPORT"

echo "Report generated: $REPORT"
