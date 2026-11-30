# GroceryMate – AWS Cloud Deployment Portfolio

## About This Project

This project demonstrates three independent deployment
approaches for an existing full-stack grocery application
on Amazon Web Services.

The original application was developed by
Alejandro Roman Ibanez.

My contribution focuses on AWS cloud infrastructure,
Linux administration, containerization, database
management, security and application deployment.

## Deployment Overview

| Deployment | Technology | Status |
|---|---|---|
| Manual | Amazon EC2 | Successfully tested |
| Managed | Elastic Beanstalk | Successfully tested |
| Containerized | ECS Fargate | Successfully tested |

## Architecture Overview

```mermaid
flowchart TD
    G[GroceryMate Application]
    G --> A[Manual Deployment]
    G --> B[Managed Deployment]
    G --> C[Container Deployment]
    A --> D[Amazon EC2]
    D --> E[Local PostgreSQL]
    B --> F[Elastic Beanstalk]
    C --> H[Application Load Balancer]
    H --> I[ECS Fargate]
    I --> J[Amazon RDS]
    K[Amazon ECR] --> I
    L[Secrets Manager] --> I
    I --> M[CloudWatch]
```

## 01 – Manual EC2 Deployment

Traditional server-based deployment.

- Amazon Linux 2023
- SSH and Linux administration
- Python and Flask
- PostgreSQL installation
- Database initialization
- Manual application startup
- AWS networking and security groups

[Source Code](../../tree/ec2-manual)

[Deployment Documentation](../../blob/ec2-manual/deployment/ec2-manual/README.md)

## 02 – Elastic Beanstalk Deployment

Managed application deployment.

- Elastic Beanstalk environment
- Gunicorn configuration
- Procfile implementation
- Python dependency troubleshooting
- Deployment package preparation
- Application logging
- Functional testing

[Source Code](../../tree/beanstalk)

[Deployment Documentation](../../blob/beanstalk/deployment/beanstalk/README.md)

## 03 – Docker and ECS Fargate Deployment

Container-based cloud deployment.

- Docker and Docker Compose
- Multi-stage container builds
- React and Python integration
- Amazon ECR
- Amazon ECS Fargate
- Application Load Balancer
- Private Amazon RDS PostgreSQL
- Dedicated VPC and subnets
- AWS Secrets Manager
- IAM execution roles
- CloudWatch monitoring
- TLS certificate verification
- Non-root container execution
- Vulnerability scanning
- Reusable ECS task definition templates

[Source Code](../../tree/docker)

[Deployment Documentation](../../blob/docker/deployment/docker/README.md)

## Skills Demonstrated

- AWS cloud architecture
- Infrastructure configuration
- Linux server administration
- Networking and security
- Docker containerization
- Database administration
- Application deployment
- Troubleshooting and monitoring
- Git version control
- Technical documentation

## Technology Stack

AWS | Linux | Docker | Python | Flask | React |
PostgreSQL | Gunicorn | Git | GitHub | AWS CLI

## Project Results

Three independent AWS deployment environments
were successfully implemented and tested.

The container deployment includes an independent
PostgreSQL database, dedicated networking,
container registry and load balancer.

The database initialization was verified with
318 products and 1235 reviews.

## Future Improvements

- AWS cost optimization
- HTTPS and custom domains
- Persistent avatar storage using Amazon S3
- Additional security hardening
- Infrastructure as Code
- Automated CI/CD pipelines
- Backup and recovery verification
- High availability improvements

## Repository Structure

- portfolio: Central project overview
- version2: Original application baseline
- ec2-manual: Manual EC2 deployment
- beanstalk: Elastic Beanstalk deployment
- docker: Docker and ECS Fargate deployment

## Original Project

https://github.com/AlejandroRomanIbanez/AWS_grocery

## Project Context

Practical cloud computing and containerization
project completed during professional IT training
at Masterschool.

Project milestone: November 30, 2026.

