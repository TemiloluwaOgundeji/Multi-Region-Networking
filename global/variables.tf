variable "primary_vpc_id" {
  description = "VPC ID from the primary region (eu-west-1)"
  type        = string
}

variable "secondary_vpc_id" {
  description = "VPC ID from the secondary region (us-east-1)"
  type        = string
}

variable "primary_private_subnet_ids" {
  description = "Private subnet IDs from the primary region"
  type        = list(string)
}

variable "secondary_private_subnet_ids" {
  description = "Private subnet IDs from the secondary region"
  type        = list(string)
}

variable "secondary_tgw_id" {
  description = "Transit Gateway ID created in the secondary region"
  type        = string
}