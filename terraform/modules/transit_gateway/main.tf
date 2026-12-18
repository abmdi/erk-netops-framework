hcl
provider "aws" {
  version = "~> 4.0"
  region  = var.region  // AWS region to deploy resources
}

resource "aws_ec2_transit_gateway" "example" {
  description = var.transit_gateway_description  // Description for the Transit Gateway

  amazon_side_asn          = var.amazon_side_asn  // ASN for the AWS side
  auto_accept_shared_attachments = var.auto_accept_shared_attachments  // Automatically accept cross-account attachments
  default_route_table_association = var.default_route_table_association  // Enable default route table association
  default_route_table_propagation = var.default_route_table_propagation  // Enable default route table propagation
  dns_support                   = var.dns_support  // DNS support for the Transit Gateway
  vpn_ecmp_support              = var.vpn_ecmp_support  // VPN Equal Cost Multi-Path (ECMP) support
}

variable "region" {
  description = "The AWS region to deploy resources"
}

variable "transit_gateway_description" {
  description = "The description of the Transit Gateway"
  default     = "Example Transit Gateway"
}

variable "amazon_side_asn" {
  description = "The ASN for the Amazon side of the gateway"
  default     = 64512
}

variable "auto_accept_shared_attachments" {
  description = "Whether to automatically accept shared attachments"
  default     = "disable"
}

variable "default_route_table_association" {
  description = "Whether to enable default route table association"
  default     = "enable"
}

variable "default_route_table_propagation" {
  description = "Whether to enable default route table propagation"
  default     = "enable"
}

variable "dns_support" {
  description = "Whether to enable DNS support"
  default     = "enable"
}

variable "vpn_ecmp_support" {
  description = "Whether to enable VPN ECMP support"
  default     = "enable"
}
