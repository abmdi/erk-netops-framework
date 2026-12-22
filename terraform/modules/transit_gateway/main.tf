hcl
// AWS Transit Gateway Module
provider "aws" {
  version = "~> 3.0"
  region  = var.region
}

resource "aws_ec2_transit_gateway" "this" {
  // Description of the Transit Gateway
  description = var.description

  // Amazon side ASN for the BGP configuration
  amazon_side_asn = var.amazon_side_asn

  // Default route table association
  default_route_table_association = var.default_route_table_association

  // Default route table propagation
  default_route_table_propagation = var.default_route_table_propagation

  // DNS support for Transit Gateway
  dns_support = var.dns_support

  // VPN ECMP support
  vpn_ecmp_support = var.vpn_ecmp_support

  // Multicast support
  multicast_support = var.multicast_support

  // Transit Gateway tags
  tags = var.tags
}

output "transit_gateway_id" {
  // Outputs the ID of the Transit Gateway
  value = aws_ec2_transit_gateway.this.id
}
