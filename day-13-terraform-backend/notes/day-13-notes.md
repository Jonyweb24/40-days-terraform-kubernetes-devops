# Day 13 - Terraform Backend

## What is Backend?
Backend manages Terraform state storage.

## Local Backend
- Stores state locally.
- Good for personal practice.
- Not shared across multiple computers.

## Remote Backend
- Stores state remotely.
- Supports team collaboration.
- Access control is important.

## S3 Backend
- Stores Terraform state in S3.
- Supports native state locking.
- use_lockfile = true enables S3 lockfile.

## State Locking
Prevents concurrent operations on the same state.

## Important Commands
- terraform init
- terraform init -migrate-state
- terraform init -reconfigure
- terraform state list
- terraform state show
- terraform output

## Security
- Never commit state files.
- Never commit credentials.
- Enable S3 bucket versioning.
- Use least-privilege IAM permissions.