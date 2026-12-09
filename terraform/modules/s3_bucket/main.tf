provider "aws" {
  version = "~> 4.0"
  region  = var.region
}

resource "aws_s3_bucket" "this" {
  bucket = var.bucket_name

  # Enable versioning to keep track of object versions
  versioning {
    enabled = true
  }

  # Enable server-side encryption for objects in the bucket
  server_side_encryption_configuration {
    rule {
      apply_server_side_encryption_by_default {
        sse_algorithm = "AES256"
      }
    }
  }

  # Define bucket policy to allow public read access
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect    = "Allow"
        Principal = "*"
        Action    = "s3:GetObject"
        Resource  = "arn:aws:s3:::${var.bucket_name}/*"
      }
    ]
  })

  tags = var.tags
}

# Output the bucket name
output "bucket_name" {
  value = aws_s3_bucket.this.bucket
}