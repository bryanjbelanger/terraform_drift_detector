resource "aws_cloudwatch_event_target" "tfer--DO-NOT-DELETE-AmazonInspectorEc2ManagedRule-002F-InspectorTarget" {
  arn           = "arn:aws:inspector2:us-east-2:::"
  force_destroy = "false"
  rule          = "DO-NOT-DELETE-AmazonInspectorEc2ManagedRule"
  target_id     = "InspectorTarget"
}

resource "aws_cloudwatch_event_target" "tfer--DO-NOT-DELETE-AmazonInspectorEc2TagManagedRule-002F-InspectorTarget" {
  arn           = "arn:aws:inspector2:us-east-2:::"
  force_destroy = "false"
  rule          = "DO-NOT-DELETE-AmazonInspectorEc2TagManagedRule"
  target_id     = "InspectorTarget"
}

resource "aws_cloudwatch_event_target" "tfer--DO-NOT-DELETE-AmazonInspectorEcrManagedRule-002F-InspectorTarget" {
  arn           = "arn:aws:inspector2:us-east-2:::"
  force_destroy = "false"
  rule          = "DO-NOT-DELETE-AmazonInspectorEcrManagedRule"
  target_id     = "InspectorTarget"
}

resource "aws_cloudwatch_event_target" "tfer--DO-NOT-DELETE-AmazonInspectorLambdaCodeManagedRule-002F-InspectorTarget" {
  arn           = "arn:aws:inspector2:us-east-2:::"
  force_destroy = "false"
  rule          = "DO-NOT-DELETE-AmazonInspectorLambdaCodeManagedRule"
  target_id     = "InspectorTarget"
}

resource "aws_cloudwatch_event_target" "tfer--DO-NOT-DELETE-AmazonInspectorLambdaManagedRule-002F-InspectorTarget" {
  arn           = "arn:aws:inspector2:us-east-2:::"
  force_destroy = "false"
  rule          = "DO-NOT-DELETE-AmazonInspectorLambdaManagedRule"
  target_id     = "InspectorTarget"
}

resource "aws_cloudwatch_event_target" "tfer--DO-NOT-DELETE-AmazonInspectorLambdaTagManagedRule-002F-InspectorTarget" {
  arn           = "arn:aws:inspector2:us-east-2:::"
  force_destroy = "false"
  rule          = "DO-NOT-DELETE-AmazonInspectorLambdaTagManagedRule"
  target_id     = "InspectorTarget"
}

resource "aws_cloudwatch_event_target" "tfer--Lab4-Route-Critical-Security-Findings-002F-Id23b92123-7969-47ac-8ae0-96d83cd46139" {
  arn           = "arn:aws:logs:us-east-2:680135733856:log-group:/aws/events/SecurityHub-Alerts-Triage"
  force_destroy = "false"
  rule          = "Lab4-Route-Critical-Security-Findings"
  target_id     = "Id23b92123-7969-47ac-8ae0-96d83cd46139"
}
