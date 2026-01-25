# Terraform State Exploration

## What Terraform State Stores
Terraform state stores metadata about managed infrastructure, including:
- Resource IDs and ARNs
- Resource attributes and current configuration
- Provider and Terraform version information
- Dependency relationships between resources

## Why Terraform State Is Critical
Terraform relies on state as its source of truth. Without accurate state:
- Terraform cannot track existing resources
- Infrastructure may be duplicated or destroyed
- Drift cannot be detected

## How State Locking Works
State locking is implemented using DynamoDB. During Terraform operations,
a lock is acquired to prevent concurrent modifications. This ensures state
consistency and avoids corruption in team environments.

## Manual State Editing Experiment
Manually editing the state file caused Terraform to misinterpret the actual
infrastructure, resulting in incorrect plans and potential destructive actions.

## State Drift and Out-of-Sync Scenarios
When infrastructure is modified outside Terraform, the state becomes out of sync.
Terraform detects this drift and attempts to reconcile the differences during the
next plan or apply operation.

## Why Manual State Editing Is Dangerous
Editing state manually can:
- Corrupt Terraform’s source of truth
- Trigger unintended resource recreation or deletion
- Break dependencies between resources

## Best Practices for Terraform State Management
- Use a remote backend such as S3
- Enable state locking with DynamoDB
- Enable versioning and encryption
- Restrict access to state files
- Never manually edit state in production
