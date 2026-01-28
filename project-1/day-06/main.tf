############################################
# DAY 06 – MAIN CONFIGURATION
############################################

terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }

    random = {
      source  = "hashicorp/random"
      version = "~> 3.5"
    }
  }
}

############################################
# PROVIDER
############################################

provider "aws" {
  region = var.aws_region
}

############################################
# EC2 INSTANCE (templatefile DEMO)
############################################

resource "aws_instance" "day6_instance" {
  ami           = "ami-0c02fb55956c7d316"
  instance_type = local.instance_type

  user_data = templatefile(
    "${path.module}/templates/userdata.sh",
    {
      instance_name  = local.title_name
      region         = var.aws_region
      enable_feature = true
    }
  )

  tags = local.final_tags
}
