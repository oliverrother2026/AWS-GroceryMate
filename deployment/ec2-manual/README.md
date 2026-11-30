# GroceryMate – Manual AWS EC2 Deployment

## Project Overview

Manual deployment of the existing GroceryMate
application on Amazon EC2.

Original application: Alejandro Roman Ibanez.

My contribution focuses on Linux server
administration, AWS infrastructure, database
configuration and application deployment.

## Technology Stack

- Amazon EC2
- Amazon Linux 2023
- Python 3.11.18
- Flask
- React
- PostgreSQL 15.20
- Git and GitHub
- SSH

## AWS Infrastructure

- Region: eu-central-1 Frankfurt
- Instance name: GroceryMate-EC2
- EC2 security group
- PostgreSQL installed directly on EC2
- Application and database on the same server
- Application port: 5000
- Database port: 5432

## Deployment Process

1. Launch an Amazon EC2 instance.
2. Connect to the Linux server using SSH.
3. Install Git and the required Python version.
4. Clone the GroceryMate repository.
5. Install the application dependencies.
6. Install and initialize PostgreSQL.
7. Configure the database and database user.
8. Import the initial product data.
9. Configure the application environment.
10. Start and test the application.

## Database Configuration

- Database engine: PostgreSQL
- Database name: grocerymate_db
- Database user: grocery_user
- Initial product count: 318
- Database connection: localhost

Database credentials are not published.

## Application Startup

Connect to the EC2 instance using SSH.

Navigate to the backend directory and activate
the configured Python environment if required.

Start the application:

    python3 run.py

Application access:

    http://EC2-PUBLIC-IP:5000

Access requires an appropriate security group rule.

## Learning Outcomes

- Linux server administration
- SSH remote access
- EC2 instance management
- Python dependency management
- PostgreSQL installation and configuration
- SQL database initialization
- AWS networking and security groups
- Manual application deployment

## Known Limitations

- Application and database share one server.
- No automatic scaling.
- No dedicated load balancer.
- Flask development server is not production-ready.
- Database user privileges require hardening.
- HTTPS configuration is pending.
- Automatic application startup requires verification.
- Backup and recovery procedures require verification.

## Project Status

Manual EC2 deployment successfully completed
as a practical AWS cloud computing exercise.

This deployment is independent of the Elastic
Beanstalk and ECS Fargate environments.

