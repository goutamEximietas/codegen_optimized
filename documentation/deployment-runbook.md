# Deployment Runbook for Task Management Application

## Purpose
This runbook provides step-by-step instructions for deploying the Task Management Application.

## Prerequisites
- Access to CI/CD pipeline and Kubernetes cluster.
- Valid credentials and permissions.

## Deployment Steps
1. Trigger CI/CD pipeline via Jenkins or GitHub Actions.
2. Monitor pipeline stages: lint, build, test, deploy.
3. Verify Helm chart deployment in Kubernetes namespace.
4. Check pod status and logs.
5. Validate service availability and health endpoints.

## Rollback Procedure
- Use Helm rollback command to revert to previous release.
- Monitor system stability post rollback.

## Contacts
- DevOps Team: devops@example.com
- Support Team: support@example.com
