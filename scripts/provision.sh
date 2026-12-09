#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "========================================"
echo " CLOUDOPS INFRASTRUCTURE PROVISIONING"
echo "========================================"

echo "[1/3] Network provisioning"
bash "$SCRIPT_DIR/network.sh"

echo "[2/3] Security provisioning"
bash "$SCRIPT_DIR/security.sh"

echo "[3/3] Compute provisioning"
bash "$SCRIPT_DIR/compute.sh"

echo "========================================"
echo " PROVISIONING WORKFLOW FINISHED"
echo "========================================"
