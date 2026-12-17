hcl
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 3.0"
    }
  }
}

provider "aws" {
  region = var.region
}

resource "aws_ec2_transit_gateway" "example" {
  description = "Example Transit Gateway"
  
  # Enable default route table association
  default_route_table_association = true
  
  # Enable default route table propagation
  default_route_table_propagation = true
  
  # Amazon side ASN
  amazon_side_asn = var.amazon_side_asn
}

resource "aws_ec2_transit_gateway_vpc_attachment" "example" {
  vpc_id              = var.vpc_id
  transit_gateway_id  = aws_ec2_transit_gateway.example.id
  subnet_ids          = var.subnet_ids

  # Configure the VPC attachment options
  transit_gateway_default_route_table_association = true
  transit_gateway_default_route_table_propagation = true
}

resource "aws_ec2_transit_gateway_route_table" "example" {
  transit_gateway_id = aws_ec2_transit_gateway.example.id
}

resource "aws_ec2_transit_gateway_route" "example" {
  destination_cidr_block = "0.0.0.0/0"
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.example.id
  transit_gateway_attachment_id  = aws_ec2_transit_gateway_vpc_attachment.example.id
}

variable "region" {
  description = "AWS Region"
  type        = string
}

variable "amazon_side_asn" {
  description = "The ASN for the Amazon side of the gateway"
  type        = number
  default     = 64512
}

variable "vpc_id" {
  description = "The ID of the VPC"
  type        = string
}

variable "subnet_ids" {
  description = "A list of subnet IDs to attach to the transit gateway"
  type        = list(string)
}
