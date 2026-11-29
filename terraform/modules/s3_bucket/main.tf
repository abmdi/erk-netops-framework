provider "aws" {
  version = ">= 3.0"
  region  = var.region
}

resource "aws_s3_bucket" "my_bucket" {
  bucket = var.bucket_name

  # Enable versioning on the S3 bucket
  versioning {
    enabled = true
  }

  # Enforce SSL requests only
  bucket_policy = <<EOF
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "EnforceSSLRequestsOnly",
      "Effect": "Deny",
      "Principal": "*",
      "Action": "s3:*",
      "Resource": [
        "arn:aws:s3:::${var.bucket_name}/*",
        "arn:aws:s3:::${var.bucket_name}"
      ],
      "Condition": {
        "Bool": {
          "aws:SecureTransport": "false"
        }
      }
    }
  ]
}
EOF
}

# Output the created bucket name
output "bucket_name" {
  value = aws_s3_bucket.my_bucket.id
}

# Variables required by the module
variable "region" {
  description = "The AWS region to deploy resources into"
  type        = string
}

variable "bucket_name" {
  description = "The name of the S3 bucket"
  type        = string
}