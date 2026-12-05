hcl
// Define the provider
provider "aws" {
  region = var.region
}

// Module to create a Transit Gateway
resource "aws_ec2_transit_gateway" "this" {
  description = "Main transit gateway for interconnecting VPCs and on-premises networks"
  amazon_side_asn = var.amazon_side_asn

  tags = {
    Name = var.tgw_name
  }
}

// Output the Transit Gateway ID
output "transit_gateway_id" {
  description = "The ID of the Transit Gateway"
  value       = aws_ec2_transit_gateway.this.id
}

// Inputs required for this module
variable "region" {
  description = "The AWS region to deploy the Transit Gateway"
  type        = string
}

variable "amazon_side_asn" {
  description = "The ASN for the Amazon side of the gateway"
  type        = number
  default     = 64512
}

variable "tgw_name" {
  description = "Name tag for the Transit Gateway"
  type        = string
}
