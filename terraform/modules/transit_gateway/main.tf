provider "aws" {
  version = "~> 3.0"
  region  = var.region
}

resource "aws_ec2_transit_gateway" "example" {
  description = var.description

  // Automatically accept shared attachments
  auto_accept_shared_attachments = var.auto_accept_shared_attachments

  // Default route table association and propagation
  default_route_table_association = var.default_route_table_association
  default_route_table_propagation = var.default_route_table_propagation

  // DNS support for the transit gateway
  dns_support = var.dns_support

  // Multicast support for the transit gateway
  multicast_support = var.multicast_support
}

resource "aws_ec2_transit_gateway_route_table" "example" {
  transit_gateway_id = aws_ec2_transit_gateway.example.id
}

resource "aws_ec2_transit_gateway_vpc_attachment" "example" {
  transit_gateway_id = aws_ec2_transit_gateway.example.id
  vpc_id             = var.vpc_id
  subnet_ids         = var.subnet_ids

  // Tags for the VPC attachment
  tags = {
    Name = "example-attachment"
  }
}

variable "region" {
  description = "The AWS region to deploy resources in"
  type        = string
}

variable "description" {
  description = "Description for the Transit Gateway"
  type        = string
}

variable "auto_accept_shared_attachments" {
  description = "Whether to automatically accept shared attachments"
  type        = string
  default     = "enable"
}

variable "default_route_table_association" {
  description = "Whether to enable default route table association"
  type        = string
  default     = "enable"
}

variable "default_route_table_propagation" {
  description = "Whether to enable default route table propagation"
  type        = string
  default     = "enable"
}

variable "dns_support" {
  description = "Whether to enable DNS support"
  type        = string
  default     = "enable"
}

variable "multicast_support" {
  description = "Whether to enable multicast support"
  type        = string
  default     = "disable"
}

variable "vpc_id" {
  description = "The ID of the VPC to attach to the Transit Gateway"
  type        = string
}

variable "subnet_ids" {
  description = "The IDs of the subnets to attach to the Transit Gateway"
  type        = list(string)
}