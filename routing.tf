resource "aws_internet_gateway" "aegis" {
  vpc_id = aws_vpc.aegis.id

  tags = {
    Name    = "aegis-igw"
    Project = "AEGIS"
  }
}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.aegis.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.aegis.id
  }

  tags = {
    Name    = "aegis-public-rt"
    Project = "AEGIS"
  }
}

resource "aws_route_table_association" "public" {
  for_each = toset(["public-a", "public-b"])

  subnet_id      = aws_subnet.aegis[each.key].id
  route_table_id = aws_route_table.public.id
}