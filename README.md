# Hotel Booking Infrastructure Assessment

## Project Overview

This repository contains the Infrastructure as Code (IaC) and database setup for a sample **Hotel Booking Application**.

The project demonstrates DevOps best practices by provisioning cloud infrastructure with Terraform, managing a local PostgreSQL database using Docker Compose, initializing the database through SQL migration scripts, populating it with sample data, and providing reusable backup and restore automation.

The repository is structured to support multiple deployment environments and reusable Terraform modules.

---

# Technology Stack

| Technology              | Purpose                                |
| ----------------------- | -------------------------------------- |
| Terraform               | Infrastructure provisioning            |
| AWS                     | Cloud infrastructure                   |
| Docker & Docker Compose | Local PostgreSQL environment           |
| PostgreSQL 16           | Relational database                    |
| Bash                    | Backup & Restore automation            |
| SQL                     | Database schema, seed data and indexes |

---

# Repository Structure

```text
.
├── infra/
│   ├── envs/
│   │   ├── dev/
│   │   └── prod/
│   ├── modules/
│   │   ├── network/
│   │   ├── ecs/
│   │   └── rds/
│   ├── providers.tf
│   ├── versions.tf
│   └── variables.tf
│
├── database/
│   ├── migrations/
│   ├── seed/
│   ├── indexes/
│   └── docker-compose.yml
│
├── scripts/
│   ├── backup.sh
│   └── restore.sh
│
├── backups/
│
└── README.md
```

---

# Architecture Overview

The infrastructure is organized into reusable Terraform modules.

* **Network Module**

  * Creates the VPC
  * Public and Private Subnets
  * Internet Gateway
  * Route Tables

* **ECS Module**

  * ECS Cluster
  * ECS Service
  * Task Definition
  * Application Load Balancer
  * Security Groups
  * IAM Roles
  * CloudWatch Log Group

* **RDS Module**

  * PostgreSQL RDS Instance
  * Database Security Group
  * Backup Configuration

The project supports separate **Development** and **Production** environments through environment-specific Terraform configurations.

---

# Prerequisites

Install the following software before running the project:

* Terraform >= 1.6
* Docker
* Docker Compose
* Git
* PostgreSQL client tools (optional)
* AWS CLI (optional)
* AWS Account (required for infrastructure deployment)

---

# Terraform Setup

Navigate to the development environment.

```bash
cd infra/envs/dev
```

Initialize Terraform.

```bash
terraform init
```

Format Terraform files.

```bash
terraform fmt -recursive
```

Validate the configuration.

```bash
terraform validate
```

Generate an execution plan.

```bash
terraform plan -refresh=false
```

Deploy the infrastructure.

```bash
terraform apply
```

> **Note:** Infrastructure deployment requires valid AWS credentials and an active AWS account.

---

# Development and Production Environments

Two environment examples are included.

```
infra/envs/dev
infra/envs/prod
```

Each environment contains its own:

* backend configuration
* variables
* terraform.tfvars
* provider configuration

This allows independent deployments while reusing the same Terraform modules.

---

# Local Database Setup

Navigate to the database directory.

```bash
cd database
```

Start PostgreSQL.

```bash
docker compose up -d
```

Verify that the container is running.

```bash
docker ps
```

Connect to PostgreSQL.

```bash
docker exec -it hotel-booking-db \
psql -U postgres -d hotel_booking
```

---

# Database Migrations

Migration scripts are located in:

```
database/migrations/
```

These scripts create:

* hotel_bookings
* booking_events

The migrations also enable the PostgreSQL `pgcrypto` extension for UUID generation.

---

# Seed Data

Seed scripts are located in:

```
database/seed/
```

The seed script inserts sample records into:

* hotel_bookings
* booking_events

Verification:

```sql
SELECT COUNT(*) FROM hotel_bookings;

SELECT COUNT(*) FROM booking_events;
```

Expected output:

```
hotel_bookings : 100 rows
booking_events : 100 rows
```

---

# Database Indexes

Indexes are located in:

```
database/indexes/
```

Indexes created include:

### hotel_bookings

* idx_hotel_bookings_org_id
* idx_hotel_bookings_city
* idx_hotel_bookings_checkin_date
* idx_hotel_bookings_status

### booking_events

* idx_booking_events_booking_id
* idx_booking_events_event_type

These indexes improve query performance on commonly searched columns.

---

# Database Backup

Create a timestamped SQL backup.

```bash
./scripts/backup.sh
```

The backup script:

* Creates the backups directory if it does not exist.
* Uses `pg_dump` to export the database.
* Generates timestamp-based backup filenames.

Example output:

```
backups/hotel_booking_YYYYMMDD_HHMMSS.sql
```

---

# Database Restore

Restore a backup.

```bash
./scripts/restore.sh backups/<backup_file>.sql
```

The restore script:

* Accepts a backup filename as input.
* Verifies that the file exists.
* Restores the database using PostgreSQL `psql`.
* Stops immediately if an SQL error occurs (`ON_ERROR_STOP=1`).

---

# Verification

## Terraform

```bash
terraform fmt -recursive

terraform init

terraform validate

terraform plan -refresh=false
```

---

## Docker

```bash
docker compose up -d

docker ps
```

---

## PostgreSQL

Verify the tables.

```sql
\dt
```

Verify the indexes.

```sql
\d hotel_bookings

\d booking_events
```

Verify the data.

```sql
SELECT COUNT(*) FROM hotel_bookings;

SELECT COUNT(*) FROM booking_events;
```

---

# Troubleshooting

## Terraform

If Terraform reports provider or validation errors:

* Verify provider versions.
* Run `terraform fmt -recursive`.
* Run `terraform validate`.

---

## Docker

If PostgreSQL fails to start:

```bash
docker compose logs
```

Verify that no other container is using the same container name or port.

---

## Database

If migration scripts do not execute automatically:

Remove the existing PostgreSQL volume and recreate the container.

```bash
docker compose down -v

docker compose up -d
```

---

## Restore Script

Restoring into an existing database may produce errors indicating that tables, indexes, or data already exist.

For a clean restore, restore into an empty database.

---

# Assumptions

* Terraform modules are designed to be reusable.
* Local development uses Docker Compose.
* AWS credentials are available when deploying infrastructure.
* Backup and restore scripts are intended for PostgreSQL.

---

# Future Improvements

Possible enhancements include:

* GitHub Actions CI pipeline
* Automated Terraform linting
* Automated SQL migration execution
* Secrets management using AWS Secrets Manager
* Monitoring with CloudWatch
* ECS Auto Scaling
* Multi-AZ RDS deployment
* Remote Terraform backend using S3 and DynamoDB

---

# Submission Checklist

✔ Terraform infrastructure code

✔ Development environment example

✔ Production environment example

✔ Docker Compose database setup

✔ SQL migration files

✔ Seed data

✔ Database backup script

✔ Database restore script

✔ README with setup and verification steps

---

# Author

**Rashid Ali**

DevOps / Cloud Engineer
