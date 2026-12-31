hcl
// Define the module for creating an S3 bucket with versioning enabled
variable "bucket_name" {
  description = "The name of the S3 bucket"
  type        = string
}

variable "region" {
  description = "The AWS region where the bucket will be created"
  type        = string
  default     = "us-east-1"
}

provider "aws" {
  region = var.region
}

resource "aws_s3_bucket" "this" {
  bucket = var.bucket_name

  // Enable versioning on the bucket
  versioning {
    enabled = true
  }

  // Enforce SSL connection to the bucket
  bucket_policy = jsonencode({
    "Version": "2012-10-17",
    "Statement": [
      {
        "Sid":       "EnforceSSLOnlyAccess",
        "Effect":    "Deny",
        "Principal": "*",
        "Action":    "s3:*",
        "Resource": [
          "arn:aws:s3:::${var.bucket_name}",
          "arn:aws:s3:::${var.bucket_name}/*"
        ],
        "Condition": {
          "Bool": {
            "aws:SecureTransport": "false"
          }
        }
      }
    ]
  })
}

output "bucket_id" {
  description = "The ID of the created S3 bucket"
  value       = aws_s3_bucket.this.id
}
