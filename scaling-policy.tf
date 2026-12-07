resource "aws_autoscaling_policy" "app_requests" {
  name                   = "aegis-app-request-tracking"
  autoscaling_group_name = aws_autoscaling_group.app.name
  policy_type            = "TargetTrackingScaling"

  target_tracking_configuration {
    target_value = 120

    predefined_metric_specification {
      predefined_metric_type = "ALBRequestCountPerTarget"
      resource_label         = "${aws_lb.aegis.arn_suffix}/${aws_lb_target_group.app.arn_suffix}"
    }
  }
}