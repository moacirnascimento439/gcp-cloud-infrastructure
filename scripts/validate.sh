#!/usr/bin/env bash

set -uo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

source "$ROOT/config/environment.sh"

PASSED=0
FAILED=0

check() {
    local NAME="$1"
    shift

    if "$@" >/dev/null 2>&1; then
        echo "[PASS] $NAME"
        PASSED=$((PASSED + 1))
    else
        echo "[FAIL] $NAME"
        FAILED=$((FAILED + 1))
    fi
}

echo "===== INFRASTRUCTURE VALIDATION ====="

check "VPC" \
    gcloud compute networks describe "$VPC_NAME" \
    --project="$PROJECT_ID"

check "Web Subnet" \
    gcloud compute networks subnets describe "$SUBNET_WEB" \
    --project="$PROJECT_ID" --region="$REGION"

check "Private Subnet" \
    gcloud compute networks subnets describe "$SUBNET_PRIVATE" \
    --project="$PROJECT_ID" --region="$REGION"

check "HTTP Firewall" \
    gcloud compute firewall-rules describe cloudops-allow-http \
    --project="$PROJECT_ID"

check "IAP Firewall" \
    gcloud compute firewall-rules describe cloudops-allow-iap-ssh \
    --project="$PROJECT_ID"

check "Service Account" \
    gcloud iam service-accounts describe "$SA_EMAIL" \
    --project="$PROJECT_ID"

check "Virtual Machine" \
    gcloud compute instances describe "$VM_NAME" \
    --project="$PROJECT_ID" --zone="$ZONE"

REMOTE=(
    gcloud compute ssh "$VM_NAME"
    --project="$PROJECT_ID"
    --zone="$ZONE"
    --tunnel-through-iap
)

check "SSH" \
    "${REMOTE[@]}" --command="true"

check "Nginx" \
    "${REMOTE[@]}" --command="systemctl is-active --quiet nginx"

check "HTTP" \
    "${REMOTE[@]}" --command="curl -fsS http://localhost"

check "Health Check" \
    "${REMOTE[@]}" --command="curl -fsS http://localhost/health | grep -q cloudops-web"

check "Ops Agent" \
    "${REMOTE[@]}" --command="systemctl is-active --quiet google-cloud-ops-agent"

check "Logging Agent" \
    "${REMOTE[@]}" --command="systemctl is-active --quiet google-cloud-ops-agent-fluent-bit"

check "Metrics Agent" \
    "${REMOTE[@]}" --command="systemctl is-active --quiet google-cloud-ops-agent-opentelemetry-collector"

echo "================================"
echo "Passed: $PASSED"
echo "Failed: $FAILED"
echo "================================"

if [[ "$FAILED" -gt 0 ]]; then
    exit 1
fi
