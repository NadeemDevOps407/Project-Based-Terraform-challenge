variable "bucket_names" {
  description = "Bucket names for count-based creation"
  type        = list(string)
  default = [
    "dev-bucket-nadeem",
    "staging-bucket-nadeem",
    "prod-bucket-nadeem"
  ]
}

variable "bucket_map" {
  description = "Bucket configuration map for for_each"
  type = map(object({
    environment = string
    versioning  = bool
  }))
  default = {
    dev = {
      environment = "dev"
      versioning  = false
    }
    staging = {
      environment = "staging"
      versioning  = true
    }
    prod = {
      environment = "prod"
      versioning  = true
    }
  }
}

variable "enable_versioning" {
  description = "Enable versioning globally"
  type        = bool
  default     = true
}
