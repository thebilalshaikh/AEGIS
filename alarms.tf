resource "aws_cloudwatch_metric_alarm" "low_healthy_targets" {
  alarm_name          = "aegis-low-healthy-targets"
  alarm_description   = "Fewer than two healthy AEGIS targets for two consecutive minutes."
  namespace           = "AWS/ApplicationELB"
  metric_name         = "HealthyHostCount"
  statistic           = "Minimum"
  period              = 60
  evaluation_periods  = 2
  datapoints_to_alarm = 2
  threshold           = 2
  comparison_operator = "LessThanThreshold"
  treat_missing_data  = "missing"
  alarm_actions       = [aws_sns_topic.alerts.arn]
  dimensions = {
    LoadBalancer = aws_lb.aegis.arn_suffix
    TargetGroup  = aws_lb_target_group.app.arn_suffix
  }
}

