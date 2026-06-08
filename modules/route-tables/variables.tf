variable "vpc_id" {
  description = "VPC ID"
  type        = string
}

variable "igw_id" {
  description = "Internet Gateway ID"
  type        = string
}

variable "public_subnet_ids" {
  type = list(string)
}

variable "private_subnet_ids" {
  type = list(string)
}

variable "db_subnet_ids" {
  type = list(string)
}

variable "nat_gateway_ids" {
  type = list(string)
}

variable "name" {
  type = string
}

variable "tgw_id" {
  description = "Transit Gateway ID"
  type        = string
}

variable "secondary_vpc_cidr" {
  type = string
}