output "vpc_id" {
  description = "Primary VPC ID"
  value       = module.vpc.vpc_id
}

output "private_subnet_ids" {
  value = module.subnets.private_subnet_ids
}