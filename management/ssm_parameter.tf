resource "aws_ssm_parameter" "tfer---002F-inspector-aws-002F-service-002F-inspector-linux-application-paths" {
  arn       = "arn:aws:ssm:us-east-2:680135733856:parameter/inspector-aws/service/inspector-linux-application-paths"
  data_type = "text"
  name      = "/inspector-aws/service/inspector-linux-application-paths"
  tier      = "Standard"
  type      = "StringList"
  value     = "NO_PATHS_DEFINED"
}

resource "aws_ssm_parameter" "tfer--AmazonCloudWatch-linux-syslog-config" {
  arn       = "arn:aws:ssm:us-east-2:680135733856:parameter/AmazonCloudWatch-linux-syslog-config"
  data_type = "text"
  name      = "AmazonCloudWatch-linux-syslog-config"
  tier      = "Standard"
  type      = "String"
  value     = "{\n  \"logs\": {\n    \"logs_collected\": {\n      \"files\": {\n        \"collect_list\": [\n          {\n            \"file_path\": \"/var/log/amazon/amazon-cloudwatch-agent/amazon-cloudwatch-agent.log\",\n            \"log_group_name\": \"Lab3-EC2-System-Logs\",\n            \"log_stream_name\": \"{instance_id}-syslog\",\n            \"retention_in_days\": 3\n          }\n        ]\n      }\n    }\n  }\n}"
}
