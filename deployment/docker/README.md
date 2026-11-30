# GroceryMate – AWS Cloud Deployment

## Project Overview

Deployment of an existing GroceryMate application using three independent AWS deployment approaches.

Original application: Alejandro Roman Ibanez.

My contribution focuses on cloud infrastructure, containerization, deployment, security, database management and operational testing.

## Deployment Approaches

| Deployment | AWS Services | Status |
|---|---|---|
| Manual | Amazon EC2 | Successfully tested |
| Managed | Elastic Beanstalk | Successfully tested |
| Containerized | ECS Fargate | Successfully tested |

## Technology Stack

- React frontend
- Python 3.11
- Flask
- Gunicorn
- PostgreSQL 17
- Docker and Docker Compose
- Linux ARM64
- Git and GitHub
- AWS CLI

## AWS Architecture

```mermaid
flowchart TD
    User[Browser] --> ALB[Application Load Balancer]
    ALB --> ECS[ECS Fargate]
    ECS --> RDS[Amazon RDS PostgreSQL]
    ECR[Amazon ECR] --> ECS
    SM[Secrets Manager] --> ECS
    ECS --> CW[CloudWatch Logs]
```

## Network Infrastructure

- AWS Region: eu-central-1 Frankfurt
- Dedicated VPC: 10.20.0.0/16
- Two public subnets
- Two private subnets
- Two Availability Zones
- Internet Gateway
- Dedicated route tables
- Dedicated security groups
- No NAT Gateway
- Private RDS database
- Public Fargate networking with restricted inbound access

## Docker Version History

### Version 1.0

- Initial application container
- Independent PostgreSQL container
- Docker Compose configuration
- Persistent database volume

### Version 2.0

- Multi-stage Docker build
- Automated React frontend compilation
- Python backend with Gunicorn
- ARM64 container image

### Version 2.1

- Non-root container execution
- Updated operating system packages
- RDS TLS certificate verification
- Same-origin API configuration
- Exclusion of local secrets and SQL dumps
- Improved container logging

## AWS Services

- Amazon VPC
- Amazon ECR
- Amazon ECS Fargate
- Amazon RDS PostgreSQL
- Application Load Balancer
- AWS Secrets Manager
- AWS IAM
- Amazon CloudWatch

## Security

- Dedicated security groups
- Restricted container ingress
- Private database without public access
- Least-privilege database application user
- Credentials stored in AWS Secrets Manager
- Encrypted RDS storage
- TLS certificate verification configured for the application
- ECR vulnerability scanning
- Non-root application container
- Local credentials excluded from Git

## Database Initialization

A dedicated initialization container was created to prepare the PostgreSQL database.

Initial verified database contents:

- 318 products
- 1235 reviews
- 0 registered users
- 0 basket items

The initialization task completed successfully.

A separate verification task confirmed database access and TLS 1.3 encryption.

The seed data is not included in this deployment directory pending a complete privacy review.

## Functional Testing

The following functions were successfully tested on AWS:

- Application homepage
- Product catalogue and images
- User registration
- User authentication
- Shopping basket
- Favorites
- Order submission

Infrastructure verification:

- ECS service running
- Load balancer target healthy
- Health endpoint returning HTTP 200
- CloudWatch application logs available
- Database connection verified

## Local Development

Start the local Docker environment:

    docker compose up -d

Local application:

    http://localhost:5002

Stop the local environment:

    docker compose down

Do not remove the Docker volume unless intentional database deletion is required.

The local Compose configuration currently references version 2.0. Version 2.1 was tested separately before deployment to AWS.

A local environment configuration is required.

## Deployment Templates

Reusable ECS task definition templates:

- ecs-app-task.template.json
- ecs-seed-task.template.json
- ecs-verify-task.template.json

AWS account IDs, endpoints and secret ARNs must be supplied before registering the task definitions.

Database initialization must not be repeated against an already initialized database.

## GitHub Branches

- version2: Original application baseline
- beanstalk: Elastic Beanstalk adaptations
- docker: Containerization and AWS ECS deployment

## Git Commit History

| Commit | Contribution |
|---|---|
| c6ea253 | Elastic Beanstalk configuration |
| 3dc63f3 | Docker containerization |
| 23b130c | Multi-stage Docker build |
| 1e39dee | Docker security hardening |
| 3223012 | Database initialization |
| ed528eb | Reusable ECS templates |
| 698762c | Protection of local configuration files |

## Known Limitations

- Public application currently uses HTTP
- HTTPS and custom domain are pending
- One Fargate task
- Single-AZ RDS database
- No fully highly available architecture
- Persistent avatar storage is pending
- Seed data privacy review is pending
- Seed and verification tasks require TLS but do not enforce full certificate verification
- One medium-severity vulnerability remained in the application image scan

Only fictional test credentials should be used until HTTPS is configured.

## Future Improvements

- HTTPS using AWS Certificate Manager
- Persistent avatar storage using Amazon S3
- AWS cost optimization
- Additional security hardening
- Automated infrastructure provisioning
- CI/CD pipeline
- Separate manual EC2 documentation

## Project Status

Successfully deployed and functionally tested on November 30, 2026.

Completed as a practical cloud computing and containerization learning project.

