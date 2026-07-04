resource "aws_cloudwatch_metric_alarm" "tfer--Lab2-High-CPU-Alarm" {
  actions_enabled     = "true"
  alarm_actions       = ["arn:aws:ssm:us-east-2:680135733856:opsitem:3#CATEGORY=Performance"]
  alarm_name          = "Lab2-High-CPU-Alarm"
  comparison_operator = "GreaterThanThreshold"
  datapoints_to_alarm = "1"

  dimensions = {
    InstanceId = "i-055686c428be15da0"
  }

  evaluation_periods = "1"
  metric_name        = "CPUUtilization"
  namespace          = "AWS/EC2"
  period             = "60"
  statistic          = "Average"
  threshold          = "70"
  treat_missing_data = "missing"
}
