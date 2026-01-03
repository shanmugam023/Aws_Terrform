# ----------------------------
# Public Route Table
# ----------------------------
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.this.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.this.id
  }

  tags = merge(
    local.common_tags,
    {
      Name = "${var.client_name}-public-rt"
    }
  )
}

resource "aws_route_table_association" "public" {
  subnet_id      = aws_subnet.public.id
  route_table_id = aws_route_table.public.id
}

# ----------------------------
# Private Route Table
# ----------------------------
resource "aws_route_table" "private" {
  vpc_id = aws_vpc.this.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.this.id
  }

  tags = merge(
    local.common_tags,
    {
      Name = "${var.client_name}-private-rt"
    }
  )
}

resource "aws_route_table_association" "private" {
  subnet_id      = aws_subnet.private.id
  route_table_id = aws_route_table.private.id
}

# ----------------------------
# DB Subnet Route Table
# ----------------------------
# Optional: If you want DB subnet isolated (no internet)
# Comment this section if DB needs no external access
resource "aws_route_table" "db" {
  vpc_id = aws_vpc.this.id

  # Only internal routes (can talk to private subnet)
  tags = merge(
    local.common_tags,
    {
      Name = "${var.client_name}-db-rt"
    }
  )
}

resource "aws_route_table_association" "db" {
  subnet_id      = aws_subnet.db.id
  route_table_id = aws_route_table.db.id
}

resource "aws_route_table" "db1" {
  vpc_id = aws_vpc.this.id

  # Only internal routes (can talk to private subnet)
  tags = merge(
    local.common_tags,
    {
      Name = "${var.client_name}-db1-rt"
    }
  )
}

resource "aws_route_table_association" "db1" {
  subnet_id      = aws_subnet.db1.id
  route_table_id = aws_route_table.db1.id
}
