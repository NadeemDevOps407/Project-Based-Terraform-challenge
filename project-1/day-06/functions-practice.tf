############################################
# DAY 06 – TERRAFORM BUILT-IN FUNCTIONS
# Complete file with all tasks
# Includes S3-safe bucket names
############################################

############################################
# TASK 1: JSON ENCODE (IAM POLICY)
############################################

resource "aws_iam_policy" "s3_read_policy" {
  name        = "day6-s3-read-policy"
  description = "Allow read-only access to S3 buckets"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "s3:GetObject",
          "s3:ListBucket"
        ]
        Resource = concat(
          [for b in var.bucket_names : "arn:aws:s3:::${b}"],
          [for b in var.bucket_names : "arn:aws:s3:::${b}/*"]
        )
      }
    ]
  })
}


############################################
# TASK 3: LIST & MAP FUNCTIONS
############################################

locals {

  # ----- LIST FUNCTIONS -----
  common_ports = [22, 80]
  extra_ports  = [443]

  all_ports = concat(local.common_ports, local.extra_ports)


  # ----- MAP FUNCTIONS -----
  default_tags = {
    Environment = var.environment
    ManagedBy   = "Terraform"
  }

  extra_tags = {
    Owner = "Day6-Lab"
  }

  final_tags = merge(local.default_tags, local.extra_tags)
}


############################################
# TASK 4: LOOKUP & DEFAULTS
############################################

locals {

  env_config = {
    dev = {
      instance_type = "t2.micro"
    }
    prod = {
      instance_type = "t3.medium"
    }
  }

  # Safe lookup with fallback
  instance_type = lookup(
    lookup(local.env_config, var.environment, {}),
    "instance_type",
    "t2.nano"
  )
}


############################################
# TASK 5: STRING FUNCTIONS & RANDOM ID (S3 SAFE)
############################################

resource "random_id" "suffix" {
  byte_length = 4
}

locals {
  app_name = "terraform-day6-lab"

  # S3-safe: lowercase letters, numbers, hyphens only
  clean_name = replace(lower(local.app_name), "_", "-")

  # Concatenate with random suffix using hyphen
  unique_resource_name = "${local.clean_name}-${random_id.suffix.hex}"

  # Truncate to 63 chars to be fully S3-compliant
  s3_bucket_name = substr(local.unique_resource_name, 0, 63)

  # Other string manipulations for demonstration
  upper_name = upper(local.app_name)
  lower_name = lower(local.app_name)
  title_name = title(local.app_name)
  short_name = substr(local.app_name, 0, 12)
}


############################################
# RESOURCES USING FUNCTIONS
############################################

# Security Group using unique resource name
resource "aws_security_group" "day6_sg" {
  name = local.unique_resource_name
  tags = local.final_tags
}

# S3 Bucket (S3-safe name)
resource "aws_s3_bucket" "day6_bucket" {
  bucket = local.s3_bucket_name
}
