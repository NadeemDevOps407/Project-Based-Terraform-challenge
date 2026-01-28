# Terraform Day-6: Built-in Functions Lab

## Overview
This lab demonstrates **Terraform built-in functions** and their practical usage in a cloud infrastructure setup.  
The main goal is to show **how functions improve modularity, readability, and automation** in Terraform.

We cover the following:

- JSON encoding
- List and map operations
- Lookup with defaults
- String functions
- Random ID generation
- Template rendering

---

## File Structure

day-06/
my-work
└── ├── main.tf
    ├── variables.tf
    ├── functions-practice.tf
    ├── templates/
    │ └── userdata.sh.tpl
    ├──README.md
└── README.md



- `main.tf` → Providers, EC2 instance, template rendering  
- `variables.tf` → Input variables (region, environment, bucket names)  
- `functions-practice.tf` → All function usages, locals, S3 bucket, IAM policy  
- `templates/userdata.sh.tpl` → Template file for EC2 userdata  
- `README.md` → Documentation  

---

## Functions Used and Use Cases

### 1. `jsonencode()`
- **Purpose:** Convert Terraform HCL objects to JSON strings.  
- **Use case:** IAM policies, S3 bucket policies, CloudWatch policies.  
- **Example:**
```hcl
resource "aws_iam_policy" "s3_read_policy" {
  name   = "day6-s3-read-policy"
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = ["s3:GetObject", "s3:ListBucket"]
        Resource = ["arn:aws:s3:::example-bucket/*"]
      }
    ]
  })
}

```
Best practice: Always use jsonencode() instead of manually writing JSON — reduces syntax errors.

2. List Functions (concat())

Purpose: Combine multiple lists into one list dynamically.

Use case: Combine ports, CIDR blocks, or resource IDs.

Example:
locals {
  common_ports = [22, 80]
  extra_ports  = [443]
  all_ports    = concat(local.common_ports, local.extra_ports)
}

Best practice: Use for dynamic resource configurations instead of hardcoding.

3. Map Functions (merge())

Purpose: Combine multiple maps into one map.

Use case: Combine default tags and environment-specific tags for resources.

Example:

locals {
  default_tags = { Environment = "dev", ManagedBy = "Terraform" }
  extra_tags   = { Owner = "Day6-Lab" }
  final_tags   = merge(local.default_tags, local.extra_tags)
}

locals {
  default_tags = { Environment = "dev", ManagedBy = "Terraform" }
  extra_tags   = { Owner = "Day6-Lab" }
  final_tags   = merge(local.default_tags, local.extra_tags)
}

Best practice: Merge maps instead of duplicating key-value pairs across resources.

4. lookup()

Purpose: Safely access map keys with optional default values.

Use case: Handle missing environment variables or configuration keys.

Example:

locals {
  env_config = { dev = { instance_type = "t2.micro" } }
  instance_type = lookup(lookup(local.env_config, var.environment, {}), "instance_type", "t2.nano")
}


Best practice: Use nested lookup() with default to prevent Terraform from crashing when keys are missing.

5. String Functions

Functions used: upper(), lower(), title(), substr(), replace()

Use case: Format resource names, generate standardized identifiers.

Example:

locals {
  app_name = "terraform-day6-lab"
  upper_name = upper(local.app_name)
  clean_name = replace(lower(local.app_name), "_", "-")
  short_name = substr(local.app_name, 0, 12)
}


Best practice: Always use string functions to maintain consistent naming standards.

6. Random ID (random_id)

Purpose: Generate unique identifiers for resources.

Use case: Ensure globally unique S3 bucket names or other resources.

Example:

resource "random_id" "suffix" {
  byte_length = 4
}
locals {
  s3_bucket_name = "${local.clean_name}-${random_id.suffix.hex}"
}


Best practice: Combine with string functions to ensure S3-compliant names.

7. Template Rendering (templatefile())

Purpose: Dynamically generate files/scripts with variables.

Use case: EC2 userdata scripts or configuration files.

Example:

user_data = templatefile("${path.module}/templates/userdata.sh.tpl", {
  instance_name  = local.title_name
  region         = var.aws_region
  enable_feature = true
})


Best practice: Keep templates modular, use placeholders for dynamic data, and leverage conditionals.

Demonstration
1. IAM Policy (jsonencode)

Policy created dynamically for S3 read access.

Example generated policy:

{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Action": ["s3:GetObject", "s3:ListBucket"],
      "Resource": [
        "arn:aws:s3:::day6-dev-bucket",
        "arn:aws:s3:::day6-dev-bucket/*",
        "arn:aws:s3:::day6-prod-bucket",
        "arn:aws:s3:::day6-prod-bucket/*"
      ]
    }
  ]
}

2. Template Rendering

userdata.sh.tpl rendered on EC2 with:

Instance Name: Terraform-Day6-Lab
Region: us-east-1
Extra feature ENABLED

3. List / Map Operations

all_ports → [22, 80, 443]

final_tags → { Environment = "dev", ManagedBy = "Terraform", Owner = "Day6-Lab" }

Best Practices Summary

Always use jsonencode() for IAM/S3 policies to avoid syntax errors.

Use locals for lists and maps, then reference them in resources.

Use lookup() with defaults for safe environment-specific configs.

String functions help enforce consistent naming conventions.

Random IDs + string functions are critical for globally unique resources.

Use templatefile() to separate scripts from Terraform code.

Comment your code and document all function usage for readability.

Conclusion

This Day-6 lab demonstrates how Terraform built-in functions enable dynamic, safe, and maintainable infrastructure code.
All functions are used with real AWS resources (IAM policy, S3 bucket, EC2 userdata) and follow best practices.