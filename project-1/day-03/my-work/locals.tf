locals {
  owner       = "Nadeem Taj"
  environment = "Learning"
  managed_by  = "Terraform"

  common_tags = {
    Owner       = local.owner
    Environment = local.environment
    ManagedBy   = local.managed_by
    AccountID   = data.aws_caller_identity.current.account_id
    Region      = data.aws_region.current.id
  }
}

