#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

source "$SCRIPT_DIR/../config/environment.sh"

if ! command -v gcloud >/dev/null 2>&1; then
    echo "[ERROR] Google Cloud CLI not found."
    exit 1
fi

get_status() {
    gcloud compute instances describe "$VM_NAME" \
        --project="$PROJECT_ID" \
        --zone="$ZONE" \
        --format="value(status)"
}

start_vm() {
    STATUS="$(get_status)"

    if [[ "$STATUS" == "RUNNING" ]]; then
        echo "[INFO] VM is already running."
        return
    fi

    if [[ "$STATUS" != "TERMINATED" ]]; then
        echo "[ERROR] Unexpected VM status: $STATUS"
        return 1
    fi

    echo "[INFO] Starting virtual machine..."

    gcloud compute instances start "$VM_NAME" \
        --project="$PROJECT_ID" \
        --zone="$ZONE"

    echo "[SUCCESS] VM started."
}

stop_vm() {
    STATUS="$(get_status)"

    if [[ "$STATUS" == "TERMINATED" ]]; then
        echo "[INFO] VM is already stopped."
        return
    fi

    if [[ "$STATUS" != "RUNNING" ]]; then
        echo "[ERROR] Unexpected VM status: $STATUS"
        return 1
    fi

    echo "[INFO] Stopping virtual machine..."

    gcloud compute instances stop "$VM_NAME" \
        --project="$PROJECT_ID" \
        --zone="$ZONE"

    echo "[SUCCESS] VM stopped."
}

show_status() {
    gcloud compute instances describe "$VM_NAME" \
        --project="$PROJECT_ID" \
        --zone="$ZONE" \
        --format="yaml(name,status,machineType,zone)"
}

connect_vm() {
    gcloud compute ssh "$VM_NAME" \
        --project="$PROJECT_ID" \
        --zone="$ZONE" \
        --tunnel-through-iap
}

case "${1:-}" in
    start)
        start_vm
        ;;
    stop)
        stop_vm
        ;;
    status)
        show_status
        ;;
    ssh)
        connect_vm
        ;;
    *)
        echo "CloudOps VM Management"
        echo ""
        echo "Usage:"
        echo "  $0 start"
        echo "  $0 stop"
        echo "  $0 status"
        echo "  $0 ssh"
        exit 1
        ;;
esac
