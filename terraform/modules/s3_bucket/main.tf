provider "aws" {
  # Use the default AWS profile for authentication
  version = "~> 3.0"
}

module "s3_bucket" {
  source = "./s3_bucket"

  # Bucket name must be unique across all AWS accounts
  name_prefix = "erk-netops"
  enable_versioning = true
  enable_logging = true
}

resource "aws_s3_bucket" "this" {
  bucket = "${module.s3_bucket.name_prefix}-${random_id.bucket_id.hex}"

  # Enable server-side encryption using AES-256
  server_side_encryption_configuration {
    rule {
      apply_server_side_encryption_by_default {
        sse_algorithm = "AES256"
      }
    }
  }

  # Enable versioning if specified
  versioning {
    enabled = var.enable_versioning
  }

  # Enable access logging if specified
  logging {
    target_bucket = var.logging_bucket_id
    target_prefix = "${module.s3_bucket.name_prefix}-logs/"
  }

  # Block public access to the bucket
  block_public_access {
    block_public_acls       = true
    ignore_public_acls      = true
    block_public_policy     = true
    restrict_public_buckets = true
  }
}

resource "random_id" "bucket_id" {
  byte_length = 4
}

variable "name_prefix" {
  description = "Prefix used for the S3 bucket name"
  type        = string
}

variable "enable_versioning" {
  description = "Boolean flag to enable versioning on the bucket"
  type        = bool
  default     = false
}

variable "enable_logging" {
  description = "Boolean flag to enable access logging on the bucket"
  type        = bool
  default     = false
}

variable "logging_bucket_id" {
  description = "The ID of the S3 bucket to store access logs"
  type        = string
  default     = ""
}