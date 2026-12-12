hcl
provider "aws" {
  region = var.region
}

resource "aws_s3_bucket" "this" {
  bucket = var.bucket_name

  # Enable versioning for the bucket
  versioning {
    enabled = true
  }

  # Set server-side encryption by default
  server_side_encryption_configuration {
    rule {
      apply_server_side_encryption_by_default {
        sse_algorithm = "AES256"
      }
    }
  }

  # Tags for the bucket
  tags = {
    Name        = var.bucket_name
    Environment = var.environment
  }
}

# Output the bucket name
output "bucket_name" {
  value = aws_s3_bucket.this.bucket
}
```

```hcl
variable "region" {
  description = "The AWS region where the S3 bucket will be created"
  type        = string
}

variable "bucket_name" {
  description = "The name of the S3 bucket"
  type        = string
}

variable "environment" {
  description = "The environment in which this resource is deployed"
  type        = string
}
