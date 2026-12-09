#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

source "$SCRIPT_DIR/../config/environment.sh"

echo "===== CLOUDOPS COMPUTE AUTOMATION ====="

INSTANCES="$(gcloud compute instances list \
    --project="$PROJECT_ID" \
    --zones="$ZONE" \
    --format='value(name)')"

if grep -Fxq "$VM_NAME" <<< "$INSTANCES"; then

    echo "[INFO] Virtual machine already exists."

else

    echo "[INFO] Virtual machine does not exist."
    echo "[WARNING] Creating a VM may generate charges."

    read -r -p "Create the virtual machine? (yes/no): " CONFIRM

    if [[ "$CONFIRM" != "yes" ]]; then
        echo "[INFO] Provisioning cancelled."
        exit 0
    fi

    gcloud compute instances create "$VM_NAME" \
        --project="$PROJECT_ID" \
        --zone="$ZONE" \
        --machine-type="$MACHINE_TYPE" \
        --network="$VPC_NAME" \
        --subnet="$SUBNET_WEB" \
        --image-family=debian-12 \
        --image-project=debian-cloud \
        --boot-disk-size=10GB \
        --boot-disk-type=pd-standard \
        --service-account="$SA_EMAIL" \
        --scopes=cloud-platform \
        --tags=web-server,iap-ssh \
        --metadata=enable-oslogin=TRUE \
        --shielded-secure-boot \
        --shielded-vtpm \
        --shielded-integrity-monitoring \
        --labels=environment=lab,project=cloudops,role=web

fi

echo ""
echo "===== INSTANCE VALIDATION ====="

gcloud compute instances describe "$VM_NAME" \
    --project="$PROJECT_ID" \
    --zone="$ZONE" \
    --format="yaml(name,status,machineType,networkInterfaces,serviceAccounts)"

echo "[SUCCESS] Compute automation finished."
