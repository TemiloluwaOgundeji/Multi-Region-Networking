provider "aws" {
  region = "us-east-1"
}

data "aws_availability_zones" "available" {}

module "vpc" {
  source     = "../../modules/vpc"
  cidr_block = "10.1.0.0/16"
  name       = "secondary"
}

module "igw" {
  source = "../../modules/igw"
  vpc_id = module.vpc.vpc_id
  name   = "secondary"
}

module "subnets" {
  source = "../../modules/subnets"

  vpc_id = module.vpc.vpc_id
  name   = "secondary"

  azs = slice(data.aws_availability_zones.available.names, 0, 2)

  public_subnets = [
    "10.1.1.0/24",
    "10.1.2.0/24"
  ]

  private_subnets = [
    "10.1.10.0/24",
    "10.1.11.0/24"
  ]

  db_subnets = [
    "10.1.20.0/24",
    "10.1.21.0/24"
  ]
}

module "nat" {
  source = "../../modules/nat"

  public_subnet_ids = module.subnets.public_subnet_ids
  name              = "secondary"
}

module "route_tables" {
  source = "../../modules/route-tables"

  vpc_id             = module.vpc.vpc_id
  igw_id             = module.igw.igw_id

  public_subnet_ids  = module.subnets.public_subnet_ids
  private_subnet_ids = module.subnets.private_subnet_ids
  db_subnet_ids      = module.subnets.db_subnet_ids

  nat_gateway_ids    = module.nat.nat_gateway_ids

 tgw_id = var.tgw_id
 secondary_vpc_cidr = "10.0.0.0/16"   

  name = "secondary"
}

module "security_groups" {
  source = "../../modules/security-groups"

  vpc_id = module.vpc.vpc_id
  name   = "secondary"
}

module "nacl" {
  source = "../../modules/nacl"

  vpc_id   = module.vpc.vpc_id
  vpc_cidr = "10.1.0.0/16"

  public_subnet_ids  = module.subnets.public_subnet_ids
  private_subnet_ids = module.subnets.private_subnet_ids
  db_subnet_ids      = module.subnets.db_subnet_ids

  name = "secondary"
}

module "flow_logs" {
  source = "../../modules/flow-logs"

  vpc_id = module.vpc.vpc_id
  name   = "secondary"
}

module "vpc_endpoints" {
  source = "../../modules/vpc-endpoints"

  vpc_id = module.vpc.vpc_id
  region = "us-east-1"
  route_table_ids = concat(
    [module.route_tables.public_route_table_id],
    module.route_tables.private_route_table_ids,
    [module.route_tables.db_route_table_ids]
  )

  name = "secondary"
}

module "nlb" {
  source = "../../modules/nlb"

  vpc_id            = module.vpc.vpc_id
  public_subnet_ids = module.subnets.public_subnet_ids

  name = "secondary"
}