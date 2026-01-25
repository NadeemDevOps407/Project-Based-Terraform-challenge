terraform {
  backend "s3" {
    bucket         = "terraform-123-bootcamp-nadeem"
    key            = "day-04/my-work/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-state-locking"
    encrypt        = true
  }
}
