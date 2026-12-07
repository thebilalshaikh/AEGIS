resource "aws_lb" "aegis" {
  name               = "aegis-alb"
  internal           = false
  load_balancer_type = "application"
  ip_address_type    = "ipv4"
  security_groups    = [aws_security_group.alb.id]
  subnets = [
    aws_subnet.aegis["public-a"].id,
    aws_subnet.aegis["public-b"].id
  ]

  tags = {
    Name    = "aegis-alb"
    Project = "AEGIS"
  }
}

resource "aws_lb_target_group" "app" {
  name        = "aegis-app-tg"
  port        = 80
  protocol    = "HTTP"
  target_type = "instance"
  vpc_id      = aws_vpc.aegis.id

  health_check {
    path    = "/health"
    matcher = "200"
  }

  tags = {
    Name    = "aegis-app-tg"
    Project = "AEGIS"
  }
}