resource "aws_vpc" "main" {
  cidr_block = "10.0.0.0/16"
  tags       = var.common_tags
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.main.id
  tags   = var.common_tags
}

resource "aws_subnet" "public" {
  vpc_id     = aws_vpc.main.id
  cidr_block = "10.0.1.0/24"
  tags       = var.common_tags
}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id
  tags   = var.common_tags

  route {
    cidr_block = "182.76.141.104/29"
    gateway_id = aws_internet_gateway.igw.id
  }

  route {
    cidr_block = "115.112.142.32/29"
    gateway_id = aws_internet_gateway.igw.id
  }

  route {
    cidr_block = "14.97.73.248/29"
    gateway_id = aws_internet_gateway.igw.id
  }
}

resource "aws_route_table_association" "public_assoc" {
  subnet_id      = aws_subnet.public.id
  route_table_id = aws_route_table.public.id
}
