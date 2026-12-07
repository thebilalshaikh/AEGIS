resource "aws_vpc" "aegis" {
  cidr_block           = "10.42.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name    = "aegis-vpc"
    Project = "AEGIS"
  }
}