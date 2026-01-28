############################################
# INPUT VARIABLES
############################################

variable "aws_region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "us-east-1"
}

variable "bucket_names" {
  description = "S3 buckets allowed for read access"
  type        = list(string)
  default     = ["day6-dev-bucket", "day6-prod-bucket"]
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "staging"
}
