variable "name" {
  type = string
}

variable "primary_vpc_id" {
  type = string
}

variable "secondary_vpc_id" {
  type = string
}

variable "primary_private_subnet_ids" {
  type = list(string)
}

variable "secondary_private_subnet_ids" {
  type = list(string)
}

variable "secondary_tgw_id" {
  type        = string
  description = "Transit Gateway ID from the secondary region"
}

variable "secondary_region" {
  type    = string
  default = "us-east-1"
}