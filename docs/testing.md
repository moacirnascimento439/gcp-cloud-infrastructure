# Infrastructure Testing

## Objective

Validate infrastructure components, application
availability and operational services.

## Automated Tests

The validation suite covers 14 checks:

1. VPC
2. Web Subnet
3. Private Subnet
4. HTTP Firewall
5. IAP Firewall
6. Service Account
7. Virtual Machine
8. SSH Connection
9. Nginx
10. HTTP Endpoint
11. Health Check
12. Ops Agent
13. Logging Agent
14. Metrics Agent

## Execution

Run from Google Cloud Shell:

    ./scripts/validate.sh

## Confirmed Previous Results

Initial execution:

- Passed: 13
- Failed: 1

After manual remediation:

- Passed: 14
- Failed: 0

## Incident

See INC-007-missing-application.md.

## Deployment Improvements

- Application file validation
- Explicit Linux permissions
- HTTP root endpoint validation
- Health endpoint validation
- Nginx configuration backup

## Final Regression Test

See tests/results/final-validation.txt.

## Limitations

The tests do not constitute a complete
security audit or production certification.

## Author

Moacir de Jesus Nascimento
