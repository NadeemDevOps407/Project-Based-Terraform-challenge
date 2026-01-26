# Day 05 – Dynamic & Conditional Resources in Terraform

## Overview

This project demonstrates how to create AWS S3 buckets dynamically using
Terraform’s `count` and `for_each` meta-arguments, and how to apply
conditional logic using variables and conditional expressions.

The goal of this day is to understand **when and why** to use each approach
and how to manage infrastructure efficiently and safely.

---

## Task 1: Create Resources Using `count`

### Description

- Uses a **list variable** to define bucket names
- Creates **3 identical S3 buckets**
- Resources are referenced using **numeric indexes**

### Bucket Names

- `dev-bucket-[yourname]`
- `staging-bucket-[yourname]`
- `prod-bucket-[yourname]`

### Example References

```hcl
aws_s3_bucket.count_buckets[0]
aws_s3_bucket.count_buckets[1]
aws_s3_bucket.count_buckets[2]

```

#### When to Use count

All resources are identical
Order or index matters
Simple iteration without custom configuration

## Task 2: Create Resources Using `for_each`

### Description

This task demonstrates the use of Terraform’s `for_each` meta-argument to
create multiple AWS S3 buckets dynamically using a map variable.

- Uses a **map variable** for configuration
- Each bucket has **different settings** (such as tags and versioning)
- Resources are referenced using **meaningful keys** instead of numeric indexes

### Example Reference

```hcl
aws_s3_bucket.foreach_buckets["prod"]

aws_s3_bucket.foreach_buckets["staging"]

aws_s3_bucket.foreach_buckets["dev"]
```


#### When to Use for_each

Resources require different configurations
Stable and readable resource identification is needed
Infrastructure is intended for production use

## Task 3: Conditional Logic

### Versioning Condition

Versioning is enabled only when **both conditions** are satisfied:

- `enable_versioning = true`
- Bucket-specific versioning is enabled

```hcl
enabled = var.enable_versioning && each.value.versioning
This ensures global control over versioning while still allowing
per-bucket configuration.

Conditional Tags

An extra tag is added only for production buckets using a conditional
expression.

each.value.environment == "prod"
  ? { Backup = "Required" }
  : {}


Production buckets receive a Backup = "Required" tag

Non-production buckets use standard tags only


---