hcl
provider "aws" {
  # Configuring AWS provider to use default profile
  region = var.region
}

resource "aws_ec2_transit_gateway" "this" {
  # Creating the AWS Transit Gateway
  description = var.description
  tags = {
    Name = var.name
  }
}

resource "aws_ec2_transit_gateway_route_table" "this" {
  # Creating a route table for the Transit Gateway
  transit_gateway_id = aws_ec2_transit_gateway.this.id

  tags = {
    Name = "${var.name}-route-table"
  }
}

resource "aws_ec2_transit_gateway_vpc_attachment" "this" {
  # Attaching a VPC to the Transit Gateway
  subnet_ids         = var.subnet_ids
  transit_gateway_id = aws_ec2_transit_gateway.this.id
  vpc_id             = var.vpc_id

  tags = {
    Name = "${var.name}-vpc-attachment"
  }
}

resource "aws_ec2_transit_gateway_route" "this" {
  # Adding a route to the Transit Gateway route table
  destination_cidr_block         = var.destination_cidr_block
  transit_gateway_attachment_id  = aws_ec2_transit_gateway_vpc_attachment.this.id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.this.id
}

variable "region" {
  # AWS region to deploy resources
  description = "The AWS region to deploy resources in"
  type        = string
}

variable "name" {
  # Name tag for resources
  description = "Name tag for the Transit Gateway resources"
  type        = string
}

variable "description" {
  # Description for the Transit Gateway
  description = "Description for the Transit Gateway"
  type        = string
}

variable "vpc_id" {
  # VPC ID to attach to the Transit Gateway
  description = "The ID of the VPC to attach to the Transit Gateway"
  type        = string
}

variable "subnet_ids" {
  # Subnet IDs for VPC attachment
  description = "List of subnet IDs for the VPC attachment"
  type        = list(string)
}

variable "destination_cidr_block" {
  # CIDR block for the route
  description = "Destination CIDR block for the Transit Gateway route"
  type        = string
}
