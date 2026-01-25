provider "aws" {
  region = "us-east-1"
}

resource "aws_s3_bucket" "state_demo" {
  bucket = "tf-day04-state-demo-nadeem-456"

  tags = {
    Purpose = "terraform-state-exploration"
  }
}