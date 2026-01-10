# Terraform Project: ALB + ASG with 2 Web Servers

This Terraform project provisions a highly available web architecture on **AWS** using:

- A custom **VPC**
- Two **public subnets** across different Availability Zones
- An **Application Load Balancer (ALB)**
- An **Auto Scaling Group (ASG)** with **2 EC2 web servers**
- **Nginx** installed via user data on Amazon Linux 2023

The ALB distributes HTTP traffic across the EC2 instances, and the infrastructure is fully reproducible using Terraform.

---

## Architecture Overview

**Components created:**

- VPC with DNS support
- Internet Gateway
- Public Route Table
- 2 Public Subnets (different AZs)
- Application Load Balancer (HTTP :80)
- Target Group with health checks
- Launch Template
- Auto Scaling Group (min/max/desired = 2)
- Security Groups:
  - ALB: allows HTTP from anywhere
  - EC2: allows HTTP from ALB and optional SSH

---

## Prerequisites

- AWS account
- AWS credentials configured locally  
  ```bash
  aws configure
