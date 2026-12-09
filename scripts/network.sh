#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

source "$SCRIPT_DIR/../config/environment.sh"

echo "===== CLOUDOPS NETWORK AUTOMATION ====="

# Check existing networks
NETWORKS="$(gcloud compute networks list \
    --project="$PROJECT_ID" \
    --format='value(name)')"

if grep -Fxq "$VPC_NAME" <<< "$NETWORKS"; then

    echo "[INFO] VPC already exists."

else

    echo "[INFO] Creating VPC..."

    gcloud compute networks create "$VPC_NAME" \
        --project="$PROJECT_ID" \
        --subnet-mode=custom \
        --bgp-routing-mode=regional \
        --description="CloudOps custom VPC"

fi

# Check regional subnets
SUBNETS="$(gcloud compute networks subnets list \
    --project="$PROJECT_ID" \
    --regions="$REGION" \
    --format='value(name)')"

# Web subnet
if grep -Fxq "$SUBNET_WEB" <<< "$SUBNETS"; then

    echo "[INFO] Web subnet already exists."

else

    gcloud compute networks subnets create "$SUBNET_WEB" \
        --project="$PROJECT_ID" \
        --network="$VPC_NAME" \
        --region="$REGION" \
        --range="$WEB_CIDR"

fi

# Private subnet
if grep -Fxq "$SUBNET_PRIVATE" <<< "$SUBNETS"; then

    echo "[INFO] Private subnet already exists."

else

    gcloud compute networks subnets create "$SUBNET_PRIVATE" \
        --project="$PROJECT_ID" \
        --network="$VPC_NAME" \
        --region="$REGION" \
        --range="$PRIVATE_CIDR" \
        --enable-private-ip-google-access

fi

echo ""
echo "===== NETWORK VALIDATION ====="

gcloud compute networks describe "$VPC_NAME" \
    --project="$PROJECT_ID" \
    --format="yaml(name,autoCreateSubnetworks,routingConfig)"

gcloud compute networks subnets list \
    --project="$PROJECT_ID" \
    --network="$VPC_NAME"

echo "[SUCCESS] Network automation finished."
