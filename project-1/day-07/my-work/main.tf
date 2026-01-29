provider "aws" {
region = "us-east-1"
}


module "dev_website" {
source = "./modules/s3-website"
bucket_name = "dev-static-website-example"


tags = {
Environment = "dev"
Owner = "terraform"
}
}


module "prod_website" {
source = "./modules/s3-website"
bucket_name = "prod-static-website-example"


index_document = "home.html"


tags = {
Environment = "prod"
Owner = "terraform"
}
}