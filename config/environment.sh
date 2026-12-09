#!/usr/bin/env bash

# CloudOps Infrastructure Lab
# Environment Configuration

export PROJECT_ID="cloudops-infrastructure-lab"

export REGION="us-central1"
export ZONE="us-central1-a"

export VPC_NAME="cloudops-vpc"

export SUBNET_WEB="cloudops-subnet-web"
export SUBNET_PRIVATE="cloudops-subnet-private"

export WEB_CIDR="10.10.1.0/24"
export PRIVATE_CIDR="10.10.2.0/24"

export VM_NAME="cloudops-vm-web-01"
export MACHINE_TYPE="e2-micro"

export SA_NAME="cloudops-vm-sa"
export SA_EMAIL="${SA_NAME}@${PROJECT_ID}.iam.gserviceaccount.com"
