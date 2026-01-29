terraform {
  required_version = ">= 1.3"
}

provider "aws" {
  region = "us-east-1"
}

resource "aws_s3_bucket" "example" {
  bucket = "dev-directory-approach-bucket-example"

  tags = {
    Environment = "dev"
    ManagedBy  = "Terraform"
  }
}

output "environment" {
  value = "dev"
}

output "bucket_name" {
  value = aws_s3_bucket.example.bucket
}
