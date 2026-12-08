resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.aegis.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type = "redirect"

    redirect {
      protocol    = "HTTPS"
      port        = "443"
      host        = "aegis.theshaikhbilal.com"
      path        = "/#{path}"
      query       = "#{query}"
      status_code = "HTTP_301"
    }
  }

  tags = {
    Name    = "aegis-http-listener"
    Project = "AEGIS"
  }
}