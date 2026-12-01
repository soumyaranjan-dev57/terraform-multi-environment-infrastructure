# Terraform Multi-Environment AWS Infrastructure

<p align="center">
  <strong>Reusable Terraform Modules | AWS | Infrastructure as Code</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Terraform-IaC-7B42BC?logo=terraform&logoColor=white" />
  <img src="https://img.shields.io/badge/AWS-Cloud-FF9900?logo=amazonaws&logoColor=white" />
  <img src="https://img.shields.io/badge/Environments-Dev%20%7C%20Stage%20%7C%20Prod-2EA44F" />
  <img src="https://img.shields.io/badge/Status-Completed-success" />
</p>

---

## Overview

This project demonstrates how to build and manage reusable, multi-environment AWS infrastructure using **Terraform Modules**.

A single reusable Child Module is called from the Root Module to provision separate infrastructure for Development, Staging, and Production environments.

The objective is to reduce code duplication, improve maintainability, and demonstrate Infrastructure as Code (IaC) practices used in real-world DevOps workflows.

## Architecture

```mermaid
flowchart TD
    A["Developer"] --> B["Terraform Root Module<br/>main.tf"]
    B --> C["Reusable Child Module<br/>infra-app"]

    C --> D["DEV Environment"]
    C --> E["STAGE Environment"]
    C --> F["PROD Environment"]

    D --> D1["1 EC2 Instance"]
    D --> D2["S3 Bucket"]
    D --> D3["DynamoDB Table"]
    D --> D4["Security Group + Key Pair"]

    E --> E1["1 EC2 Instance"]
    E --> E2["S3 Bucket"]
    E --> E3["DynamoDB Table"]
    E --> E4["Security Group + Key Pair"]

    F --> F1["2 EC2 Instances"]
    F --> F2["S3 Bucket"]
    F --> F3["DynamoDB Table"]
    F --> F4["Security Group + Key Pair"]

    D1 --> G["AWS Infrastructure"]
    E1 --> G
    F1 --> G

    style A fill:#263238,color:#fff,stroke:#90A4AE
    style B fill:#4527A0,color:#fff,stroke:#B39DDB
    style C fill:#00695C,color:#fff,stroke:#80CBC4
    style D fill:#145A32,color:#fff,stroke:#58D68D
    style E fill:#154360,color:#fff,stroke:#5DADE2
    style F fill:#784212,color:#fff,stroke:#F5B041
    style G fill:#B9770E,color:#fff,stroke:#F9E79F
```

## AWS Resources Created

| Resource | Dev | Stage | Prod |
|---|---:|---:|---:|
| EC2 Instances | 1 | 1 | 2 |
| S3 Buckets | 1 | 1 | 1 |
| DynamoDB Tables | 1 | 1 | 1 |
| Security Groups | 1 | 1 | 1 |
| EC2 Key Pairs | 1 | 1 | 1 |

**Total: 16 AWS resources provisioned and successfully destroyed after verification.**

## Project Structure

```text
terraform-modules-app/
│
├── main.tf
├── providers.tf
├── terraform.tf
├── .terraform.lock.hcl
├── .gitignore
│
└── infra-app/
    ├── ec2.tf
    ├── s3.tf
    ├── dynamodb.tf
    └── variables.tf
```

## Terraform Concepts Practiced

- Terraform Root and Child Modules
- Reusable Infrastructure Modules
- Input Variables
- Resource Naming using Environment Variables
- Terraform `count` Meta-Argument
- AWS Provider Configuration
- Data Sources (Default VPC)
- EC2 Instances and Security Groups
- AWS S3 Buckets
- DynamoDB Tables
- Terraform Init, Plan, Apply and Destroy
- Infrastructure verification through AWS Console

## Deployment Workflow

```bash
# Initialize Terraform
terraform init

# Validate configuration
terraform validate

# Preview infrastructure changes
terraform plan

# Create AWS infrastructure
terraform apply

# Destroy resources after verification
terraform destroy
```

## Environments

The same reusable child module is called three times from the root module:

- **Development:** 1 EC2 instance with separate S3 and DynamoDB resources.
- **Staging:** 1 EC2 instance with separate S3 and DynamoDB resources.
- **Production:** 2 EC2 instances with separate S3 and DynamoDB resources.

Each environment uses its own resource naming convention.

## Security Note

This is a hands-on learning project. The example Security Group currently allows SSH access from `0.0.0.0/0`. For real-world deployments, restrict SSH access to trusted IP addresses and review security configurations before provisioning.

The local Terraform state files and SSH public key are excluded from Git using `.gitignore`.

## Cleanup

All 16 AWS resources created during this project were successfully destroyed using:

```bash
terraform destroy
```

No project infrastructure is intended to remain running in AWS.

---

## Author

**Soumya Ranjan Barik**

B.Tech Computer Science Engineering

**Cloud | DevOps | AWS | Terraform**

GitHub: [soumyaranjan-dev57](https://github.com/soumyaranjan-dev57)

---

<p align="center">
  <strong>Learning by Building. Automating with Terraform. Growing in Cloud & DevOps.</strong>
</p>
