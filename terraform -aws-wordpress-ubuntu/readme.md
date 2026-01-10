# Terraform AWS WordPress (Ubuntu EC2)

This project deploys a **WordPress website on an Ubuntu 24.04 EC2 instance** using **Terraform** and **AWS**.  
The EC2 instance installs and configures Apache, PHP, MySQL, and WordPress automatically via `user_data`.

> ⚠️ This setup is intended for **learning and demo purposes**, not production use.

---

## Architecture

- AWS EC2 (Ubuntu 24.04)
- Apache + PHP
- MySQL (local on EC2)
- WordPress
- Security Group (SSH, HTTP, HTTPS)
- AMI retrieved dynamically via AWS SSM Parameter Store

---

## Prerequisites

Ensure the following are installed and configured:

- **Terraform >= 1.5**
- **AWS CLI**
- **AWS credentials configured**
  ```bash
  aws configure
Deployment
1. Initialize Terraform
-terraform init

2. Review the plan
-terraform plan

3. Apply the configuration
-terraform apply


Confirm with yes.

Access WordPress

After deployment, Terraform will output the website URL:

website_url = http://ec2-xx-xx-xx-xx.compute.amazonaws.com


Open the URL in a browser to complete the WordPress setup.
