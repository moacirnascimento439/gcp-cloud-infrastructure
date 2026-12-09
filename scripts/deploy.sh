#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

source "$ROOT/config/environment.sh"

SSH_ARGS=(
    --project="$PROJECT_ID"
    --zone="$ZONE"
    --tunnel-through-iap
)

echo "===== APPLICATION DEPLOYMENT ====="

gcloud compute ssh "$VM_NAME" "${SSH_ARGS[@]}" \
    --command="mkdir -p ~/cloudops-deploy"

gcloud compute scp --recurse \
    "$ROOT/app" \
    "$VM_NAME:~/cloudops-deploy/" \
    "${SSH_ARGS[@]}"

gcloud compute scp \
    "$ROOT/config/nginx/cloudops.conf" \
    "$VM_NAME:~/cloudops-deploy/cloudops.conf" \
    "${SSH_ARGS[@]}"

gcloud compute ssh "$VM_NAME" "${SSH_ARGS[@]}" \
    --command='
        set -eu

        sudo apt-get update
        sudo apt-get install -y nginx curl

        sudo mkdir -p /var/www/cloudops

        sudo cp -r ~/cloudops-deploy/app/. /var/www/cloudops/

        sudo cp ~/cloudops-deploy/cloudops.conf \
            /etc/nginx/sites-available/cloudops

        sudo ln -sfn \
            /etc/nginx/sites-available/cloudops \
            /etc/nginx/sites-enabled/cloudops

        sudo rm -f /etc/nginx/sites-enabled/default

        sudo nginx -t
        sudo systemctl enable --now nginx
        sudo systemctl reload nginx

        curl -fsS http://localhost/health
        echo
    '

echo "[SUCCESS] Deployment completed."
