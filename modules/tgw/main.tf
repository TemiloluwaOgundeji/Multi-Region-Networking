# PRIMARY TRANSIT GATEWAY
resource "aws_ec2_transit_gateway" "this" {
  provider = aws.primary

  description                     = "${var.name}-tgw"
  auto_accept_shared_attachments  = "enable"
  default_route_table_association = "enable"
  default_route_table_propagation = "enable"

  tags = {
    Name = "${var.name}-tgw"
  }
}

# ATTACH PRIMARY VPC TO TGW
resource "aws_ec2_transit_gateway_vpc_attachment" "primary" {
  provider = aws.primary

  transit_gateway_id = aws_ec2_transit_gateway.this.id
  vpc_id             = var.primary_vpc_id
  subnet_ids         = var.primary_private_subnet_ids

  tags = {
    Name = "${var.name}-primary-attachment"
  }
}

# PEERING BETWEEN THE TWO TRANSIT GATEWAYS (CROSS-REGION)
resource "aws_ec2_transit_gateway_peering_attachment" "cross_region" {
  provider = aws.primary

  transit_gateway_id      = aws_ec2_transit_gateway.this.id
  peer_transit_gateway_id = var.secondary_tgw_id
  peer_region             = var.secondary_region

  tags = {
    Name = "${var.name}-tgw-peering"
  }
}

# Accepts the cross-region TGW peering in the secondary region:
resource "aws_ec2_transit_gateway_peering_attachment_accepter" "cross_region" {
  provider                      = aws.secondary
  transit_gateway_attachment_id = aws_ec2_transit_gateway_peering_attachment.cross_region.id

  tags = {
    Name = "${var.name}-tgw-peering-accepted"
  }
}


