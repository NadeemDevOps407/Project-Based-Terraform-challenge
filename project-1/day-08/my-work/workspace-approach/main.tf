provider "aws" {
region = var.region
}


variable "region" {
type = string
}


variable "instance_type" {
type = string
}


resource "aws_s3_bucket" "example" {
bucket = "${terraform.workspace}-env-bucket-example"
}


output "workspace_name" {
value = terraform.workspace
}