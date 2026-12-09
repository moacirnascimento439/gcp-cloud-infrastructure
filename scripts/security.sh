#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

source "$SCRIPT_DIR/../config/environment.sh"

echo "===== CLOUDOPS SECURITY AUTOMATION ====="

FIREWALLS="$(gcloud compute firewall-rules list \
    --project="$PROJECT_ID" \
    --format='value(name)')"

# HTTP firewall rule
if grep -Fxq "cloudops-allow-http" <<< "$FIREWALLS"; then

    echo "[INFO] HTTP firewall already exists."

else

    gcloud compute firewall-rules create cloudops-allow-http \
        --project="$PROJECT_ID" \
        --network="$VPC_NAME" \
        --direction=INGRESS \
        --priority=1000 \
        --action=ALLOW \
        --rules=tcp:80 \
        --source-ranges=0.0.0.0/0 \
        --target-tags=web-server

fi

# IAP SSH firewall rule
if grep -Fxq "cloudops-allow-iap-ssh" <<< "$FIREWALLS"; then

    echo "[INFO] IAP firewall already exists."

else

    gcloud compute firewall-rules create cloudops-allow-iap-ssh \
        --project="$PROJECT_ID" \
        --network="$VPC_NAME" \
        --direction=INGRESS \
        --priority=1000 \
        --action=ALLOW \
        --rules=tcp:22 \
        --source-ranges=35.235.240.0/20 \
        --target-tags=iap-ssh

fi

# Service Account
ACCOUNTS="$(gcloud iam service-accounts list \
    --project="$PROJECT_ID" \
    --format='value(email)')"

if grep -Fxq "$SA_EMAIL" <<< "$ACCOUNTS"; then

    echo "[INFO] Service Account already exists."

else

    gcloud iam service-accounts create "$SA_NAME" \
        --project="$PROJECT_ID" \
        --display-name="CloudOps VM Service Account"

fi

# Minimum IAM permissions
for ROLE in roles/logging.logWriter roles/monitoring.metricWriter; do

    echo "[INFO] Ensuring IAM role: $ROLE"

    gcloud projects add-iam-policy-binding "$PROJECT_ID" \
        --member="serviceAccount:$SA_EMAIL" \
        --role="$ROLE" \
        --condition=None \
        --quiet \
        >/dev/null

done

echo ""
echo "===== FIREWALL VALIDATION ====="

gcloud compute firewall-rules list \
    --project="$PROJECT_ID" \
    --filter="network:$VPC_NAME"

echo ""
echo "===== IAM VALIDATION ====="

gcloud projects get-iam-policy "$PROJECT_ID" \
    --flatten="bindings[].members" \
    --filter="bindings.members=serviceAccount:$SA_EMAIL" \
    --format="table(bindings.role)"

echo "[SUCCESS] Security automation finished."
