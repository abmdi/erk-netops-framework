hcl
// Define the Terraform provider for AWS
provider "aws" {
  region = var.region
}

// Define the S3 bucket module
module "s3_bucket" {
  source = "./modules/s3_bucket"

  // Pass in required variables
  bucket_name = var.bucket_name
  versioning  = var.versioning
}

// Declare variables for the S3 bucket
variable "region" {
  description = "The AWS region to deploy resources"
  type        = string
}

variable "bucket_name" {
  description = "The name of the S3 bucket"
  type        = string
}

variable "versioning" {
  description = "Enable versioning for the S3 bucket"
  type        = bool
  default     = false
}

// Create the S3 bucket resource
resource "aws_s3_bucket" "this" {
  bucket = var.bucket_name

  // Enable versioning if set to true
  versioning {
    enabled = var.versioning
  }

  // Enforce encryption by default
  server_side_encryption_configuration {
    rule {
      apply_server_side_encryption_by_default {
        sse_algorithm = "AES256"
      }
    }
  }

  // Enable public access block to prevent public access
  block_public_access {
    block_public_acls   = true
    block_public_policy = true
    ignore_public_acls  = true
    restrict_public_buckets = true
  }
}

// Output the bucket name
output "bucket_name" {
  description = "The name of the created S3 bucket"
  value       = aws_s3_bucket.this.bucket
}
