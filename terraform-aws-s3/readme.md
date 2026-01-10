# Terraform AWS S3 Bucket

This project provisions an **Amazon S3 bucket using Terraform**.  
It demonstrates basic Terraform usage with the AWS provider, including bucket creation and outputs.

> ⚠️ This setup is intended for **learning and demo purposes**.

---

## Architecture

- Amazon S3
- Terraform (AWS provider)
- AWS IAM credentials via AWS CLI or SSO

---

## Prerequisites

Make sure the following are installed and configured:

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

Outputs

After deployment, Terraform will output:

bucket_name = my-unique-s3-bucket-12345
bucket_arn  = arn:aws:s3:::my-unique-s3-bucket-12345

Cleanup

To avoid unnecessary AWS charges, destroy the resources when finished:

-terraform destroy
