# Public Subnet (for Load Balancer)
resource "aws_subnet" "public" {
  vpc_id                  = aws_vpc.this.id
  cidr_block              = var.public_subnet_cidr
  availability_zone       = var.availability_zone
  map_public_ip_on_launch = true

  tags = merge(
    local.common_tags,
    {
      Name                     = "${var.client_name}-public-subnet"
      "kubernetes.io/role/elb" = "1"
    }
  )
}

# Private Subnet (for K8s Worker Nodes)
resource "aws_subnet" "private" {
  vpc_id            = aws_vpc.this.id
  cidr_block        = var.private_subnet_cidr
  availability_zone = var.availability_zone

  tags = merge(
    local.common_tags,
    {
      Name = "${var.client_name}-private-subnet"
    }
  )
}

# DB Subnet (AZ1)
resource "aws_subnet" "db" {
  vpc_id            = aws_vpc.this.id
  cidr_block        = var.db_subnet_cidr
  availability_zone = var.db_az1 # AZ1

  tags = merge(
    local.common_tags,
    {
      Name = "${var.client_name}-db-subnet"
    }
  )
}

# DB Subnet (AZ2)
resource "aws_subnet" "db1" {
  vpc_id            = aws_vpc.this.id
  cidr_block        = var.db1_subnet_cidr
  availability_zone = var.db_az2  # AZ2

  tags = merge(
    local.common_tags,
    {
      Name = "${var.client_name}-db1-subnet"
    }
  )
}
