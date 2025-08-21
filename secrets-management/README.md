# Secrets Management for Task Management Application

This directory contains configuration and scripts for managing secrets securely using AWS Secrets Manager and Kubernetes External Secrets.

## External Secrets
- `external-secret.yaml`: Kubernetes ExternalSecret manifest to sync secrets from AWS Secrets Manager into Kubernetes secrets.

## Secret Rotation
- `secret-rotation-policy.json`: Sample AWS Secrets Manager rotation policy configuration.

## Usage
1. Deploy External Secrets Operator in the Kubernetes cluster.
2. Apply `external-secret.yaml` to sync secrets.
3. Configure AWS Secrets Manager rotation Lambda functions as per policy.
4. Inject secrets into pods via environment variables or volume mounts referencing Kubernetes secrets.

## Security
- Ensure IAM roles and policies restrict access to secrets.
- Use Kubernetes RBAC to limit secret access.
- Rotate secrets regularly as per policy.
