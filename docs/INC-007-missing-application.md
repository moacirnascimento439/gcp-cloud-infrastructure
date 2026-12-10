# INC-007 - Missing Application Directory

## Symptom

Infrastructure validation returned:

- Passed: 13
- Failed: 1
- Failed component: HTTP

## Diagnosis

The application directory did not exist:

/var/www/cloudops/

The Nginx service and health endpoint were operational,
but the application files were missing.

## Resolution

- Transferred index.html using SCP through IAP.
- Created the application directory.
- Installed the application file.
- Applied appropriate Linux permissions.
- Validated the Nginx configuration.
- Reloaded the Nginx service.
- Repeated infrastructure validation.

## Result

- Passed: 14
- Failed: 0

## Lessons Learned

Infrastructure availability does not guarantee
application availability.

## Preventive Action

Improve deployment automation by validating
application files and the root HTTP endpoint.

## Pending Investigation

Determine why the previous automated deployment
did not create the application directory.

## Status

Service restored.
Deployment automation review pending.
