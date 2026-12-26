hcl
// Define the provider
provider "aws" {
  region = var.region
}

// Define the module for creating an S3 bucket
module "s3_bucket" {
  source = "./modules/s3_bucket"

  bucket_name = var.bucket_name
  region      = var.region
}

// Main S3 bucket resource
resource "aws_s3_bucket" "this" {
  bucket = var.bucket_name

  // Enable versioning on the bucket
  versioning {
    enabled = true
  }

  // Enable default server-side encryption
  server_side_encryption_configuration {
    rule {
      apply_server_side_encryption_by_default {
        sse_algorithm = "AES256"
      }
    }
  }

  tags = {
    Name        = var.bucket_name
    Environment = var.environment
  }
}

// Output the bucket name
output "bucket_name" {
  value = aws_s3_bucket.this.bucket
}
