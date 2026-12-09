#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

source "$ROOT/config/environment.sh"

SSH_ARGS=(
    --project="$PROJECT_ID"
    --zone="$ZONE"
    --tunnel-through-iap
)

echo "===== MONITORING AUTOMATION ====="

gcloud compute ssh "$VM_NAME" "${SSH_ARGS[@]}" \
    --command="mkdir -p ~/cloudops-deploy"

gcloud compute scp \
    "$ROOT/config/monitoring/ops-agent.yaml" \
    "$VM_NAME:~/cloudops-deploy/ops-agent.yaml" \
    "${SSH_ARGS[@]}"

gcloud compute ssh "$VM_NAME" "${SSH_ARGS[@]}" \
    --command='
        set -eu

        if ! dpkg -s google-cloud-ops-agent 2>/dev/null |
            grep -q "Status: install ok installed"; then

            curl -fsSLO https://dl.google.com/cloudagents/add-google-cloud-ops-agent-repo.sh

            sudo bash add-google-cloud-ops-agent-repo.sh --also-install

        fi

        if [ -f /etc/google-cloud-ops-agent/config.yaml ]; then
            sudo cp /etc/google-cloud-ops-agent/config.yaml \
                "/etc/google-cloud-ops-agent/config.yaml.$(date +%s).bak"
        fi

        sudo cp ~/cloudops-deploy/ops-agent.yaml \
            /etc/google-cloud-ops-agent/config.yaml

        sudo systemctl enable google-cloud-ops-agent
        sudo systemctl restart google-cloud-ops-agent

        sudo systemctl list-units --all \
            "google-cloud-ops-agent*" --no-pager
    '

echo "[SUCCESS] Monitoring configured."
