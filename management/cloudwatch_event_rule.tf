resource "aws_cloudwatch_event_rule" "tfer--DO-NOT-DELETE-AmazonInspectorEc2ManagedRule" {
  description    = "Managed rule used to route EC2 Events to Inspector"
  event_bus_name = "default"
  event_pattern  = "{\"detail\":{\"state\":[\"running\",\"stopped\",\"terminated\"]},\"detail-type\":[\"EC2 Instance State-change Notification\"],\"source\":[\"aws.ec2\"]}"
  force_destroy  = "false"
  is_enabled     = "true"
  name           = "DO-NOT-DELETE-AmazonInspectorEc2ManagedRule"
  state          = "ENABLED"
}

resource "aws_cloudwatch_event_rule" "tfer--DO-NOT-DELETE-AmazonInspectorEc2TagManagedRule" {
  description    = "Managed rule used to route EC2 Tag Change Events to Inspector"
  event_bus_name = "default"
  event_pattern  = "{\"detail\":{\"resource-type\":[\"instance\"],\"service\":[\"ec2\"]},\"detail-type\":[\"Tag Change on Resource\"],\"source\":[\"aws.tag\"]}"
  force_destroy  = "false"
  is_enabled     = "true"
  name           = "DO-NOT-DELETE-AmazonInspectorEc2TagManagedRule"
  state          = "ENABLED"
}

resource "aws_cloudwatch_event_rule" "tfer--DO-NOT-DELETE-AmazonInspectorEcrManagedRule" {
  description    = "Managed rule used to route ECR and ECS Events to Inspector"
  event_bus_name = "default"
  event_pattern  = "{\"account\":[\"680135733856\"],\"detail-type\":[\"ECR Image Action\",\"ECR Scan Resource Change\",\"ECS Task State Change\",\"ECR Replication Action\"],\"source\":[\"aws.ecr\",\"aws.ecs\"]}"
  force_destroy  = "false"
  is_enabled     = "true"
  name           = "DO-NOT-DELETE-AmazonInspectorEcrManagedRule"
  state          = "ENABLED"
}

resource "aws_cloudwatch_event_rule" "tfer--DO-NOT-DELETE-AmazonInspectorLambdaCodeManagedRule" {
  description    = "Managed rule used to route Lambda Code Change Events to Inspector"
  event_bus_name = "default"
  event_pattern  = "{\"detail\":{\"resourceId\":{\"lambda\":{\"codeSha256\":[{\"exists\":true}],\"functionName\":[{\"exists\":true}]}}},\"detail-type\":[\"Scan Successful\",\"Scan In Progress\",\"Scan Failed\"],\"source\":[\"aws.codeguru-security\"]}"
  force_destroy  = "false"
  is_enabled     = "true"
  name           = "DO-NOT-DELETE-AmazonInspectorLambdaCodeManagedRule"
  state          = "ENABLED"
}

resource "aws_cloudwatch_event_rule" "tfer--DO-NOT-DELETE-AmazonInspectorLambdaManagedRule" {
  description    = "Managed rule used to route lambda Events to Inspector"
  event_bus_name = "default"
  event_pattern  = "{\"detail\":{\"eventSource\":[\"lambda.amazonaws.com\"],\"managementEvent\":[true]},\"detail-type\":[\"AWS API Call via CloudTrail\"],\"source\":[\"aws.lambda\"]}"
  force_destroy  = "false"
  is_enabled     = "true"
  name           = "DO-NOT-DELETE-AmazonInspectorLambdaManagedRule"
  state          = "ENABLED"
}

resource "aws_cloudwatch_event_rule" "tfer--DO-NOT-DELETE-AmazonInspectorLambdaTagManagedRule" {
  description    = "Managed rule used to route Lambda Tag Change Events to Inspector"
  event_bus_name = "default"
  event_pattern  = "{\"detail\":{\"service\":[\"lambda\"]},\"detail-type\":[\"Tag Change on Resource\"],\"source\":[\"aws.tag\"]}"
  force_destroy  = "false"
  is_enabled     = "true"
  name           = "DO-NOT-DELETE-AmazonInspectorLambdaTagManagedRule"
  state          = "ENABLED"
}

resource "aws_cloudwatch_event_rule" "tfer--Lab4-Route-Critical-Security-Findings" {
  event_bus_name = "default"
  event_pattern  = "{\"detail\":{\"findings\":{\"Severity\":{\"Label\":[\"CRITICAL\",\"HIGH\"]}}},\"detail-type\":[\"Security Hub Findings - Imported\"],\"source\":[\"aws.securityhub\",\"custom.securityhub\"]}"
  force_destroy  = "false"
  is_enabled     = "true"
  name           = "Lab4-Route-Critical-Security-Findings"
  state          = "ENABLED"
}
