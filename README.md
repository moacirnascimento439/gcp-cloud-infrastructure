# CloudOps Infrastructure Lab

![Google Cloud](https://img.shields.io/badge/Google_Cloud-4285F4?style=for-the-badge&logo=googlecloud&logoColor=white)
![Linux](https://img.shields.io/badge/Linux-FCC624?style=for-the-badge&logo=linux&logoColor=black)
![Bash](https://img.shields.io/badge/Bash-4EAA25?style=for-the-badge&logo=gnubash&logoColor=white)
![Nginx](https://img.shields.io/badge/Nginx-009639?style=for-the-badge&logo=nginx&logoColor=white)

## Overview

A hands-on cloud engineering project focused on
designing, provisioning, securing, automating,
monitoring and validating infrastructure on
Google Cloud Platform.

This project demonstrates foundational cloud
engineering and operational practices through
a practical infrastructure laboratory.

## Architecture

See the architecture documentation:

[Infrastructure Architecture](architecture/architecture.md)

## Technologies

| Technology | Purpose |
|---|---|
| Google Cloud | Cloud infrastructure |
| Compute Engine | Virtual machine |
| VPC | Network isolation |
| IAM | Access management |
| IAP | Secure administrative access |
| Debian Linux | Operating system |
| Nginx | Web server |
| Cloud Monitoring | Infrastructure metrics |
| Cloud Logging | Centralized logging |
| Ops Agent | Telemetry collection |
| Bash | Infrastructure automation |
| Git | Version control |

## Infrastructure Components

- Custom-mode VPC
- Regional web and private subnets
- Dedicated service account
- Restricted SSH access through IAP
- HTTP firewall rule
- Compute Engine virtual machine
- Nginx web application
- HTTP health endpoint
- Ops Agent

## Automation

| Script | Responsibility |
|---|---|
| vm.sh | VM lifecycle management |
| inventory.sh | Resource inventory |
| network.sh | Network provisioning |
| security.sh | IAM and firewall configuration |
| compute.sh | Virtual machine provisioning |
| provision.sh | Provisioning orchestration |
| deploy.sh | Application deployment |
| monitoring.sh | Monitoring configuration |
| validate.sh | Infrastructure validation |
| cleanup.sh | Cleanup preview |

## Getting Started

Prerequisites:

- Google Cloud project
- Billing configuration
- Google Cloud CLI
- Appropriate IAM permissions
- Bash environment

Review config/environment.sh before running
any infrastructure provisioning commands.

## Operations

Start the virtual machine:

    ./scripts/vm.sh start

Check instance status:

    ./scripts/vm.sh status

Connect using IAP:

    ./scripts/vm.sh ssh

Generate infrastructure inventory:

    ./scripts/inventory.sh

Validate infrastructure:

    ./scripts/validate.sh

Stop the virtual machine:

    ./scripts/vm.sh stop

Preview cleanup:

    ./scripts/cleanup.sh

## Testing

The infrastructure validation suite contains
14 automated resource and service checks.

The latest confirmed validation achieved:

- 14 passed
- 0 failed

Additional security and resilience validation
evidence is maintained separately.

## Engineering Practices

- Principle of least privilege
- Centralized environment configuration
- Resource existence checks
- Secure administrative connectivity
- Infrastructure automation
- Application health checks
- Troubleshooting and incident documentation
- Cost awareness

## Known Limitations

- Single virtual machine
- No high availability
- No load balancer
- No HTTPS configuration
- No Terraform state management
- No CI/CD pipeline
- No automatic rollback
- Cleanup preview only
- Deployment automation requires further review

## Future Improvements

- Terraform Infrastructure as Code
- GitHub Actions CI/CD
- HTTPS and managed certificates
- Load balancing
- Managed instance groups
- Automated alerting
- Custom monitoring dashboards
- Automated deployment verification

## Cost Awareness

Cloud resources may generate charges.

Stop unused virtual machines and review
persistent disks, network resources and
billing reports regularly.

## Author

Moacir de Jesus Nascimento

Cloud Engineering Portfolio Project

## Disclaimer

This is an educational cloud infrastructure
laboratory, not a production-ready system.
