resource "aws_autoscaling_group" "app" {
  name                      = "aegis-app-asg"
  min_size                  = 2
  desired_capacity          = 2
  max_size                  = 4
  health_check_type         = "ELB"
  health_check_grace_period = 180

  vpc_zone_identifier = [
    aws_subnet.aegis["private-a"].id,
    aws_subnet.aegis["private-b"].id
  ]

  target_group_arns = [aws_lb_target_group.app.arn]

  launch_template {
    id      = aws_launch_template.app.id
    version = aws_launch_template.app.latest_version
  }

  tag {
    key                 = "Project"
    value               = "AEGIS"
    propagate_at_launch = true
  }
  lifecycle {
    ignore_changes = [desired_capacity]
  }
  depends_on = [aws_lb_listener.http]
}