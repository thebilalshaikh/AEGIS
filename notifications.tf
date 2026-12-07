resource "aws_sns_topic" "alerts" {
  name = "aegis-alerts"

  tags = {
    Project = "AEGIS"
  }
}
resource "aws_sns_topic_policy" "alerts" {
  arn = aws_sns_topic.alerts.arn

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Sid       = "AllowAegisHealthAlarm"
      Effect    = "Allow"
      Principal = { Service = "cloudwatch.amazonaws.com" }
      Action    = "sns:Publish"
      Resource  = aws_sns_topic.alerts.arn
      Condition = {
        ArnEquals = {
          "aws:SourceArn" = aws_cloudwatch_metric_alarm.low_healthy_targets.arn
        }
      }
    }]
  })
}
