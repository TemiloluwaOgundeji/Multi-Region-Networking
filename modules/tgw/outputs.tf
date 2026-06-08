output "tgw_id" {
  value = aws_ec2_transit_gateway.this.id
}

output "primary_attachment_id" {
  value = aws_ec2_transit_gateway_vpc_attachment.primary.id
}