provider "aws" {
  # AWS region to deploy resources
  region = var.region
}

resource "aws_s3_bucket" "example" {
  # Unique bucket name (must be globally unique)
  bucket = var.bucket_name

  # Enable versioning to keep multiple versions of an object in one bucket
  versioning {
    enabled = var.enable_versioning
  }

  # Enable server-side encryption by default
  server_side_encryption_configuration {
    rule {
      apply_server_side_encryption_by_default {
        sse_algorithm = "AES256"
      }
    }
  }

  # Enforce SSL requests only
  bucket_policy = <<EOF
  {
    "Version": "2012-10-17",
    "Statement": [
      {
        "Sid": "DenyUnencryptedObjectUploads",
        "Effect": "Deny",
        "Principal": "*",
        "Action": "s3:PutObject",
        "Resource": "arn:aws:s3:::${var.bucket_name}/*",
        "Condition": {
          "StringNotEquals": {
            "s3:x-amz-server-side-encryption": "AES256"
          }
        }
      }
    ]
  }
  EOF
}

variable "region" {
  # AWS region to deploy resources
  description = "The AWS region to deploy resources"
  type        = string
  default     = "us-west-2"
}

variable "bucket_name" {
  # Name for the S3 bucket
  description = "The name of the S3 bucket"
  type        = string
}

variable "enable_versioning" {
  # Flag to enable versioning
  description = "Enable versioning for the S3 bucket"
  type        = bool
  default     = true
}

output "bucket_name" {
  # Output the name of the created bucket
  description = "The name of the S3 bucket"
  value       = aws_s3_bucket.example.id
}