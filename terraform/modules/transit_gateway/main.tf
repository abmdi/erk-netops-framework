provider "aws" {
  region = var.region
}

resource "aws_ec2_transit_gateway" "example" {
  description = "Example Transit Gateway"
  
  // Optionally specify Amazon side ASN
  amazon_side_asn = var.amazon_side_asn

  // Enable default route propagation
  default_route_table_association = var.default_route_table_association

  // Enable propagation to default route table
  default_route_table_propagation = var.default_route_table_propagation

  // Specify DNS support for the Transit Gateway
  dns_support = var.dns_support

  // Enable VPN ECMP support
  vpn_ecmp_support = var.vpn_ecmp_support

  // Enable auto accept shared attachments
  auto_accept_shared_attachments = var.auto_accept_shared_attachments

  // Tags for the resource
  tags = var.tags
}

variable "region" {
  description = "The AWS region to deploy the Transit Gateway"
  type        = string
  default     = "us-east-1"
}

variable "amazon_side_asn" {
  description = "The Autonomous System Number (ASN) for the Amazon side of the Gateway"
  type        = number
  default     = 64512
}

variable "default_route_table_association" {
  description = "Whether resource attachments are associated with the default route table"
  type        = string
  default     = "enable"
}

variable "default_route_table_propagation" {
  description = "Whether resource attachments automatically propagate routes to the default propagation route table"
  type        = string
  default     = "enable"
}

variable "dns_support" {
  description = "Whether DNS support is enabled for the Transit Gateway"
  type        = string
  default     = "enable"
}

variable "vpn_ecmp_support" {
  description = "Whether VPN Equal Cost Multipath Protocol support is enabled"
  type        = string
  default     = "enable"
}

variable "auto_accept_shared_attachments" {
  description = "Whether resource attachments from AWS Resource Access Manager are automatically accepted"
  type        = string
  default     = "disable"
}

variable "tags" {
  description = "A mapping of tags to assign to the resource"
  type        = map(string)
  default     = {
    Name = "Example-Transit-Gateway"
  }
}