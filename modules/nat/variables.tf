variable "public_subnet_ids" {
  description = "List of public subnet IDs"
  type        = list(string)
}

variable "name" {
  description = "Name prefix"
  type        = string
}