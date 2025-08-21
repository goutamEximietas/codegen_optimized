# Infrastructure as Code (IaC) for Task Management Application

## Overview
This Terraform module provisions AWS infrastructure including VPC, EKS cluster, and node groups.

## Standards
- Use AWS native resources exclusively.
- Enforce tagging standards for cost allocation and ownership.
- Use Terraform modules for reusable components.
- Validate configurations with `terraform validate` and `terraform fmt`.

## Usage
1. Configure AWS credentials.
2. Customize variables in `terraform.tfvars` or via CLI.
3. Run `terraform init`.
4. Run `terraform plan` and `terraform apply`.

## Compliance
- Ensure all resources are tagged.
- Monitor resource usage and costs.
- Regularly update Terraform providers and modules.
