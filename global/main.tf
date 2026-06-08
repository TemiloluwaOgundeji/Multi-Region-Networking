provider "aws" {
  alias  = "primary"
  region = "eu-west-1"
}

provider "aws" {
  alias  = "secondary"
  region = "us-east-1"
}


module "tgw" {
  source = "../modules/tgw"

  providers = {
    aws.primary   = aws.primary
    aws.secondary = aws.secondary
  }

  name = "multi-region"

  primary_vpc_id   = var.primary_vpc_id
  secondary_vpc_id = var.secondary_vpc_id

  primary_private_subnet_ids   = var.primary_private_subnet_ids
  secondary_private_subnet_ids = var.secondary_private_subnet_ids

  secondary_tgw_id = var.secondary_tgw_id
}