variable "aws_region" {
  description = "The AWS region where resources will be created"
  type        = string
  default     = "us-east-1"
}

variable "bucket_name" {
  description = "The name of the S3 bucket (must be globally unique)"
  type        = string
}

variable "bucket_tags" {
  description = "A map of tags to assign to the bucket"
  type        = map(string)
  default = {
    Environment = "Dev"
    Project     = "TerraformLearning"
    ManagedBy   = "Terraform"
  }
}