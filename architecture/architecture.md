# CloudOps Infrastructure Architecture

## Architecture Diagram

```mermaid
flowchart TD
    USER[Internet Users]
    ADMIN[Cloud Engineer]

    subgraph GCP[Google Cloud Platform]
        FW[HTTP Firewall]
        IAP[Identity-Aware Proxy]

        subgraph VPC[Custom VPC]
            subgraph WEB[Web Subnet - 10.10.1.0/24]
                VM[Compute Engine - Debian 12]
                NGINX[Nginx]
                APP[Web Application]
                OPS[Ops Agent]

                VM --> NGINX
                NGINX --> APP
                VM --> OPS
            end

            subgraph PRIVATE[Private Subnet - 10.10.2.0/24]
                PGA[Private Google Access]
            end
        end

        IAM[Service Account]
        LOG[Cloud Logging]
        MON[Cloud Monitoring]

        FW --> VM
        IAP --> VM
        VM -.-> IAM
        OPS --> LOG
        OPS --> MON
    end

    USER -->|HTTP| FW
    ADMIN -->|SSH| IAP
```

## Author

Moacir de Jesus Nascimento
