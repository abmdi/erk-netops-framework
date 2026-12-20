hcl
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 4.0"
    }
  }

  required_version = ">= 1.0.0"
}

variable "tgw_name" {
  description = "The name of the Transit Gateway"
  type        = string
}

variable "amazon_side_asn" {
  description = "The Autonomous System Number (ASN) for the Amazon side of the gateway"
  type        = number
  default     = 64512
}

resource "aws_ec2_transit_gateway" "this" {
  description        = var.tgw_name
  amazon_side_asn    = var.amazon_side_asn

  # Enable default route propagation
  default_route_table_propagation = "enable"

  # Enable default route table association
  default_route_table_association = "enable"

  # Enable Auto Accept Shared Attachments
  auto_accept_shared_attachments = "enable"

  # Enable DNS Support
  dns_support = "enable"

  # Enable VPN ECMP Support
  vpn_ecmp_support = "enable"

  tags = {
    Name = var.tgw_name
  }
}

output "transit_gateway_id" {
  description = "The ID of the Transit Gateway"
  value       = aws_ec2_transit_gateway.this.id
}
