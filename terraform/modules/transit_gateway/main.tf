hcl
// Define the main module for AWS Transit Gateway and VPC attachments
provider "aws" {
  // AWS region where resources will be created
  region = var.region
}

resource "aws_ec2_transit_gateway" "example" {
  // Set the description for the Transit Gateway
  description = "Example Transit Gateway"

  // Enable default route table association
  default_route_table_association = true

  // Enable default route table propagation
  default_route_table_propagation = true
}

resource "aws_ec2_transit_gateway_vpc_attachment" "example" {
  // ID of the Transit Gateway to attach the VPCs to
  transit_gateway_id = aws_ec2_transit_gateway.example.id

  // IDs of the VPCs to attach
  vpc_id = var.vpc_id

  // List of subnet IDs within the VPC for the attachment
  subnet_ids = var.subnet_ids
}

variable "region" {
  // Region variable to specify where resources should be created
  description = "The AWS region to deploy resources in."
  type        = string
}

variable "vpc_id" {
  // VPC ID to which the Transit Gateway will attach
  description = "The ID of the VPC to attach to the Transit Gateway."
  type        = string
}

variable "subnet_ids" {
  // Subnet IDs within the VPC for the Transit Gateway attachment
  description = "A list of subnet IDs for the VPC attachment."
  type        = list(string)
}
