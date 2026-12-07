resource "aws_security_group" "alb" {
  name        = "aegis-alb-sg"
  description = "Security group for the public AEGIS load balancer"
  vpc_id      = aws_vpc.aegis.id

  tags = {
    Name    = "aegis-alb-sg"
    Project = "AEGIS"
  }
}

resource "aws_security_group" "app" {
  name        = "aegis-app-sg"
  description = "Security group for the private AEGIS application instances"
  vpc_id      = aws_vpc.aegis.id

  tags = {
    Name    = "aegis-app-sg"
    Project = "AEGIS"
  }
}