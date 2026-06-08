# PUBLIC ROUTE TABLE

resource "aws_route_table" "public" {
  vpc_id = var.vpc_id

  tags = {
    Name = "${var.name}-public-rt"
  }
}

resource "aws_route" "public_internet" {
  route_table_id         = aws_route_table.public.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = var.igw_id
}

resource "aws_route_table_association" "public_assoc" {
  count = length(var.public_subnet_ids)

  subnet_id      = var.public_subnet_ids[count.index]
  route_table_id = aws_route_table.public.id
}



# PRIVATE ROUTE TABLES (ONE PER AZ)

resource "aws_route_table" "private" {
  count  = length(var.private_subnet_ids)
  vpc_id = var.vpc_id

  tags = {
    Name = "${var.name}-private-rt-${count.index}"
  }
}

resource "aws_route" "private_nat" {
  count = length(var.private_subnet_ids)

  route_table_id         = aws_route_table.private[count.index].id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = var.nat_gateway_ids[count.index]
}

resource "aws_route_table_association" "private_assoc" {
  count = length(var.private_subnet_ids)

  subnet_id      = var.private_subnet_ids[count.index]
  route_table_id = aws_route_table.private[count.index].id
}

resource "aws_route" "private_to_tgw" {
  count = length(var.private_subnet_ids)

  route_table_id         = aws_route_table.private[count.index].id
  destination_cidr_block = var.secondary_vpc_cidr
  transit_gateway_id     = var.tgw_id
}


# DATABASE ROUTE TABLE

resource "aws_route_table" "db" {
  count  = length(var.db_subnet_ids)    
  vpc_id = var.vpc_id
  tags = { Name = "${var.name}-db-rt-${count.index}" }
}

resource "aws_route_table_association" "db_assoc" {
  count          = length(var.db_subnet_ids)
  subnet_id      = var.db_subnet_ids[count.index]
  route_table_id = aws_route_table.db[count.index].id
}

resource "aws_route" "db_nat" {
  count                  = length(var.db_subnet_ids)
  route_table_id         = aws_route_table.db[count.index].id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = var.nat_gateway_ids[count.index]   
}