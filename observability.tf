resource "aws_cloudwatch_dashboard" "aegis" {
  dashboard_name = "aegis-operations"

  dashboard_body = jsonencode({
    widgets = [
      {
        type   = "metric"
        x      = 0
        y      = 0
        width  = 12
        height = 6

        properties = {
          title  = "Healthy ALB targets (AEGIS)"
          view   = "timeSeries"
          region = "ap-south-1"
          stat   = "Minimum"
          period = 60
          metrics = [[
            "AWS/ApplicationELB", "HealthyHostCount",
            "LoadBalancer", aws_lb.aegis.arn_suffix,
            "TargetGroup", aws_lb_target_group.app.arn_suffix
          ]]
        }
      },
      {
        type   = "metric"
        x      = 12
        y      = 0
        width  = 12
        height = 6

        properties = {
          title  = "ALB requests per minute"
          view   = "timeSeries"
          region = "ap-south-1"
          stat   = "Sum"
          period = 60
          metrics = [[
            "AWS/ApplicationELB", "RequestCount",
            "LoadBalancer", aws_lb.aegis.arn_suffix
          ]]
        }
      },
      {
        type   = "metric"
        x      = 0
        y      = 6
        width  = 12
        height = 6

        properties = {
          title  = "ALB and application 5xx errors"
          view   = "timeSeries"
          region = "ap-south-1"
          stat   = "Sum"
          period = 60
          metrics = [
            [
              "AWS/ApplicationELB", "HTTPCode_ELB_5XX_Count",
              "LoadBalancer", aws_lb.aegis.arn_suffix
            ],
            [
              "AWS/ApplicationELB", "HTTPCode_Target_5XX_Count",
              "LoadBalancer", aws_lb.aegis.arn_suffix,
              "TargetGroup", aws_lb_target_group.app.arn_suffix
            ]
          ]
        }
      }
    ]
  })
}
