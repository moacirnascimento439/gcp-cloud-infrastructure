#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

source "$ROOT/config/environment.sh"

SSH_ARGS=(
    --project="$PROJECT_ID"
    --zone="$ZONE"
    --tunnel-through-iap
)

echo "===== CLOUDOPS DEPLOYMENT ====="

test -s "$ROOT/app/index.html"
test -s "$ROOT/config/nginx/cloudops.conf"

echo "[INFO] Preparing remote environment"

gcloud compute ssh "$VM_NAME" "${SSH_ARGS[@]}" \
    --command='mkdir -p ~/cloudops-deploy'

echo "[INFO] Transferring application"

gcloud compute scp \
    "$ROOT/app/index.html" \
    "$VM_NAME:~/cloudops-deploy/index.html" \
    "${SSH_ARGS[@]}"

gcloud compute scp \
    "$ROOT/config/nginx/cloudops.conf" \
    "$VM_NAME:~/cloudops-deploy/cloudops.conf" \
    "${SSH_ARGS[@]}"

echo "[INFO] Publishing application"

gcloud compute ssh "$VM_NAME" "${SSH_ARGS[@]}" \
    --command='
        set -eu

        if ! command -v nginx >/dev/null; then
            sudo apt-get update
            sudo apt-get install -y nginx curl
        fi

        sudo install -d -m 755 /var/www/cloudops

        sudo install -o root -g root -m 644 \
            ~/cloudops-deploy/index.html \
            /var/www/cloudops/index.html

        if [ -f /etc/nginx/sites-available/cloudops ]; then
            sudo cp /etc/nginx/sites-available/cloudops \
                /etc/nginx/sites-available/cloudops.bak
        fi

        sudo install -m 644 \
            ~/cloudops-deploy/cloudops.conf \
            /etc/nginx/sites-available/cloudops

        sudo ln -sfn \
            /etc/nginx/sites-available/cloudops \
            /etc/nginx/sites-enabled/cloudops

        sudo rm -f /etc/nginx/sites-enabled/default

        sudo nginx -t

        sudo systemctl enable --now nginx
        sudo systemctl reload nginx

        echo "[TEST] Application file"
        sudo test -s /var/www/cloudops/index.html

        echo "[TEST] HTTP root endpoint"
        curl -fsS --max-time 10 http://localhost/ >/dev/null

        echo "[TEST] Health endpoint"
        curl -fsS --max-time 10 http://localhost/health

        echo
        echo "[SUCCESS] Remote deployment validated"
    '

echo "[SUCCESS] Deployment completed"
