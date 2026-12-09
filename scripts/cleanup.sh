#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

source "$ROOT/config/environment.sh"

echo "===== CLEANUP PREVIEW ====="

echo "Project: $PROJECT_ID"
echo "Virtual Machine: $VM_NAME"
echo "Service Account: $SA_EMAIL"
echo "Firewall: cloudops-allow-http"
echo "Firewall: cloudops-allow-iap-ssh"
echo "Subnet: $SUBNET_WEB"
echo "Subnet: $SUBNET_PRIVATE"
echo "VPC: $VPC_NAME"

echo ""
echo "[PREVIEW] No resources were deleted."
