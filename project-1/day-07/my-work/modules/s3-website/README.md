# S3 Static Website Module


## Description
This Terraform module provisions an AWS S3 bucket configured for **static website hosting** with public read access.


## Features
- Static website configuration
- Public access policy
- Configurable index & error documents
- Reusable and production-ready


## Usage


```hcl
module "website" {
source = "./modules/s3-website"


bucket_name = "my-static-site"
tags = {
Environment = "dev"
}
}
```


---

## Features

- Reusable Terraform module
- S3 static website hosting
- Public read access using IAM policy
- Environment-specific configuration
- Clean separation of concerns
- Follows Terraform module best practices

---

## Module: `s3-website`

### Purpose
The `s3-website` module provisions:
- An S3 bucket
- Static website configuration
- Public access policy
- Configurable index and error documents
- Optional tagging support

---

## Usage Example

```hcl
module "dev_website" {
  source      = "./modules/s3-website"
  bucket_name = "dev-static-website-example"

  tags = {
    Environment = "dev"
  }
}
```


#### Root Configuration (Multiple Environments)

```hcl
module "dev_website" {
  source      = "./modules/s3-website"
  bucket_name = "dev-static-website-example"
}

module "prod_website" {
  source      = "./modules/s3-website"
  bucket_name = "prod-static-website-example"
  index_document = "home.html"
}
```

#### Input modules 
| Name           | Description       | Type        | Default    |
| -------------- | ----------------- | ----------- | ---------- |
| bucket_name    | Name of S3 bucket | string      | required   |
| index_document | Index document    | string      | index.html |
| error_document | Error document    | string      | error.html |
| tags           | Resource tags     | map(string) | `{}`       |


#### Output modules
| Name             | Description        |
| ---------------- | ------------------ |
| bucket_name      | Name of the bucket |
| bucket_arn       | ARN of the bucket  |
| website_endpoint | Static website URL |


---
##### Requirements

**Terraform >= 1.3
AWS Provider >= 5.0
AWS account with S3 permissions**
**
Deployment Steps**
```python
terraform init
terraform plan
terraform apply
```

**Verification**

Upload index.html and error.html to the bucket

Run:

terraform output


Open the website_endpoint URL in a browser

Best Practices Demonstrated

Reusable modules

No hard-coded values

Clear inputs and outputs

Environment separation

Clean documentation

Notes

This setup is suitable for learning, labs, and real-world Terraform projects

*** For production use, consider adding:***

CloudFront
Custom domain (Route53)
HTTPS with ACM

##### Author

Terraform Learning Project