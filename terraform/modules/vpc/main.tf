hcl
// Define a Terraform module for creating an AWS VPC

// Specify the required provider
provider "aws" {
  region = var.region // Use the region specified in variables
}

// Define the VPC resource
resource "aws_vpc" "main" {
  cidr_block = var.cidr_block // Use the CIDR block specified in variables

  // Enable DNS support and hostnames
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = var.vpc_name // Tag the VPC with a name
  }
}

// Define output to get VPC ID
output "vpc_id" {
  value = aws_vpc.main.id // Output the VPC ID
  description = "The ID of the created VPC"
}

// Define variables for the module
variable "region" {
  description = "The AWS region to create the VPC in"
  type        = string
}

variable "cidr_block" {
  description = "The CIDR block for the VPC"
  type        = string
}

variable "vpc_name" {
  description = "The name to assign to the VPC"
  type        = string
}
```

This Terraform module creates an AWS VPC and outputs its ID. It includes variables for region, CIDR block, and VPC name, making it reusable and adaptable for different environments.