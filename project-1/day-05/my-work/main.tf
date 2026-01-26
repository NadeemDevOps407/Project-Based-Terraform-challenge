provider "aws" {
  region = "us-east-1"
}

############################
# Task 1: count
############################

resource "aws_s3_bucket" "count_buckets" {
  count  = length(var.bucket_names)
  bucket = var.bucket_names[count.index]

  tags = {
    Environment = var.bucket_names[count.index]
    Method      = "count"
  }
}

############################
# Task 2 & 3: for_each + conditionals
############################

resource "aws_s3_bucket" "foreach_buckets" {
  for_each = var.bucket_map
  bucket   = "${each.key}-bucket-nadeem-foreach"

  versioning {
    enabled = var.enable_versioning && each.value.versioning
  }

  tags = merge(
    {
      Environment = each.value.environment
      Method      = "for_each"
    },
    each.value.environment == "prod"
      ? { Backup = "Required" }
      : {}
  )
}

############################
# Outputs (Referencing)
############################

output "count_dev_bucket" {
  value = aws_s3_bucket.count_buckets[0].bucket
}

output "count_staging_bucket" {
  value = aws_s3_bucket.count_buckets[1].bucket
}

output "count_prod_bucket" {
  value = aws_s3_bucket.count_buckets[2].bucket
}

output "foreach_prod_bucket" {
  value = aws_s3_bucket.foreach_buckets["prod"].bucket
}
