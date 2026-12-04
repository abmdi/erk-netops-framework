hcl
// Define the Terraform provider for AWS
provider "aws" {
  region = var.aws_region // AWS region variable
}

// Create a module to manage an S3 Bucket
module "s3_bucket" {
  source        = "terraform-aws-modules/s3-bucket/aws" // Reuse existing module for best practices
  bucket        = var.bucket_name // Bucket name passed as a variable
  acl           = "private" // Set default ACL to private for security
  force_destroy = true // Allow bucket deletion even if it contains objects
  versioning {
    enabled = true // Enable versioning to protect against accidental deletions
  }
  tags = {
    Environment = var.environment // Tag for identifying the environment (e.g., dev, prod)
  }
}

// Define input variables for the module
variable "bucket_name" {
  description = "The name of the S3 bucket"
  type        = string
}

variable "aws_region" {
  description = "The AWS region to deploy the resources"
  type        = string
}

variable "environment" {
  description = "The environment for which the bucket is being created"
  type        = string
}
