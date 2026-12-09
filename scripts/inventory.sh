#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

source "$SCRIPT_DIR/../config/environment.sh"

echo "========================================"
echo " CLOUDOPS INFRASTRUCTURE INVENTORY"
echo "========================================"

echo "Date: $(date -u)"
echo "Project: $PROJECT_ID"

echo ""
echo "===== VIRTUAL MACHINES ====="

gcloud compute instances list \
    --project="$PROJECT_ID"

echo ""
echo "===== VPC NETWORKS ====="

gcloud compute networks list \
    --project="$PROJECT_ID"

echo ""
echo "===== SUBNETS ====="

gcloud compute networks subnets list \
    --project="$PROJECT_ID" \
    --network="$VPC_NAME"

echo ""
echo "===== FIREWALL RULES ====="

gcloud compute firewall-rules list \
    --project="$PROJECT_ID" \
    --filter="network:$VPC_NAME"

echo ""
echo "===== PERSISTENT DISKS ====="

gcloud compute disks list \
    --project="$PROJECT_ID"

echo ""
echo "===== SERVICE ACCOUNTS ====="

gcloud iam service-accounts list \
    --project="$PROJECT_ID"

echo ""
echo "========================================"
echo " INVENTORY FINISHED"
echo "========================================"
