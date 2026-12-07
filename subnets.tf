locals {
  subnets = {
    public-a  = { az = "ap-south-1a", cidr = "10.42.1.0/24" }
    public-b  = { az = "ap-south-1b", cidr = "10.42.2.0/24" }
    private-a = { az = "ap-south-1a", cidr = "10.42.11.0/24" }
    private-b = { az = "ap-south-1b", cidr = "10.42.12.0/24" }
  }
}

resource "aws_subnet" "aegis" {
  for_each = local.subnets

  vpc_id                  = aws_vpc.aegis.id
  availability_zone       = each.value.az
  cidr_block              = each.value.cidr
  map_public_ip_on_launch = false

  tags = {
    Name    = "aegis-${each.key}"
    Project = "AEGIS"
  }
}