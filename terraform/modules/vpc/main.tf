hcl
// Define a Terraform module for creating a VPC
module "vpc" {
  source = "terraform-aws-modules/vpc/aws"

  // VPC configuration
  name                 = "erk-netops-vpc"
  cidr                 = "10.0.0.0/16" // CIDR block for the VPC
  azs                  = ["us-east-1a", "us-east-1b", "us-east-1c"] // Availability Zones
  private_subnets      = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"] // Private subnets
  public_subnets       = ["10.0.101.0/24", "10.0.102.0/24", "10.0.103.0/24"] // Public subnets
  enable_dns_support   = true // Enable DNS support
  enable_dns_hostnames = true // Enable DNS hostnames

  // Tags for resources
  tags = {
    Terraform   = "true"
    Environment = "production"
  }
}
```

FILE_PATH: .github/workflows/ci-cd-pipeline.yml