#create nat gateway in public subnet 1a

locals {
  env = terraform.workspace

  common_tags = {
    Env = local.env
    Team = "CloudOps"
    Owner = "Me"
    Purpose = "Scalable-and-Secure-2-tier-Arch"

  }
}



resource "aws_eip" "nat_eip_web" {
  domain = "vpc"

  tags      = merge(
    local.common_tags,
    {
      Name    = "${local.env}-nat-eip-web"
    }
  )
}

resource "aws_nat_gateway" "nat_gateway_web" {
  allocation_id = aws_eip.nat_eip_web.id
  subnet_id     = var.pub_sub_1a_id

  tags      = merge(
    local.common_tags,
    {
      Name    = "${local.env}-nat-gateway-web-tier"
    }
  )
  
}

resource "aws_eip" "nat_eip_db" {
  domain = "vpc"

  tags      = merge(
    local.common_tags,
    {
      Name    = "${local.env}-nat-eip-db"
    }
  )
}

resource "aws_nat_gateway" "nat_gateway_db" {
  allocation_id = aws_eip.nat_eip_db.id
  subnet_id     = var.pub_sub_2b_id

  tags      = merge(
    local.common_tags,
    {
      Name    = "${local.env}-nat-gateway-db-tier"
    }
  )
  
}

#create route table for web tier and add private route
resource "aws_route_table" "private_route_table_web" {
  vpc_id       = var.vpc_id

  route {
    cidr_block = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.nat_gateway_web.id
  }

  tags = merge(
    local.common_tags,
    {
      Name    = "${local.env}-private-route-table-web-tier"
    }
  )
}

#create route table for data tier and add private route
resource "aws_route_table" "private_route_table_db" {
  vpc_id       = var.vpc_id

  route {
    cidr_block = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.nat_gateway_db.id
  }

  tags = merge(
    local.common_tags,
    {
      Name    = "${local.env}-private-route-table-db-tier"
    }
  )
}


# associate private app subnet pri-sub-3a to private route table web tier
resource "aws_route_table_association" "pri-sub-3a_route_table_association_web" {
  subnet_id           = var.pri_sub_3a_id
  route_table_id      = aws_route_table.private_route_table_web.id
}

# associate private app subnet pri-sub-4b to private route table web tier
resource "aws_route_table_association" "pri-sub-4b_route_table_association_web" {
  subnet_id           = var.pri_sub_4b_id
  route_table_id      = aws_route_table.private_route_table_web.id
}

# associate private data subnet pri-sub-5a to private route table db tier
resource "aws_route_table_association" "pri-sub-5a_route_table_association_db" {
  subnet_id           = var.pri_sub_5a_id
  route_table_id      = aws_route_table.private_route_table_db.id
}

# associate private data subnet pri-sub-6b to private route table db tier
resource "aws_route_table_association" "pri-sub-6b_route_table_association_db" {
  subnet_id           = var.pri_sub_6b_id
  route_table_id      = aws_route_table.private_route_table_db.id

}





