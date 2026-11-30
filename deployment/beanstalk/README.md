# GroceryMate – AWS Elastic Beanstalk Deployment

## Project Overview

Deployment of the existing GroceryMate application
using AWS Elastic Beanstalk.

Original application: Alejandro Roman Ibanez.

My contribution focuses on managed cloud deployment,
application configuration, dependency management,
troubleshooting and functional testing.

## Technology Stack

- AWS Elastic Beanstalk
- Python
- Flask
- React
- Gunicorn
- PostgreSQL
- Git and GitHub

## Deployment Approach

Elastic Beanstalk manages the underlying application
infrastructure and simplifies application deployment
and environment management.

## Application Modifications

- Added a Procfile for Gunicorn.
- Configured application startup on port 8000.
- Corrected requirements.txt encoding.
- Adapted frontend build paths for Elastic Beanstalk.
- Adapted application logging.
- Removed database URI output from application logs.

## Procfile

    web: gunicorn --bind 0.0.0.0:8000 run:app

## Deployment Process

1. Prepare the application source code.
2. Correct Python dependency configuration.
3. Configure the Gunicorn application server.
4. Adapt application paths for Elastic Beanstalk.
5. Create a deployment ZIP archive.
6. Exclude local environments and credentials.
7. Upload the application to Elastic Beanstalk.
8. Investigate deployment errors using logs.
9. Deploy the corrected application package.
10. Perform functional application tests.

## Deployment Package

The successful deployment package was:

    GroceryMate-Beanstalk-v5.zip

Local virtual environments, credentials, backups
and unnecessary development files were excluded.

## Functional Testing

The following functions were successfully tested:

- Application access
- User registration
- User authentication
- Shopping basket
- Order submission
- Favorites

## Learning Outcomes

- Managed application deployment
- Elastic Beanstalk environment management
- Python dependency troubleshooting
- Application server configuration
- Deployment package preparation
- Cloud application logging
- Functional application testing

## GitHub Version History

Branch: beanstalk

Commit: c6ea253

Configure GroceryMate for AWS Elastic Beanstalk
deployment.

## Known Limitations

- Exact database infrastructure requires verification.
- HTTPS configuration requires verification.
- Scaling configuration requires verification.
- Backup and recovery procedures require verification.
- AWS operating costs require analysis.

## Project Status

Successfully deployed and functionally tested
on November 26, 2026.

This deployment is maintained separately from
the manual EC2 and Docker ECS Fargate deployments.

