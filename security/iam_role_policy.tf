resource "aws_iam_role_policy" "tfer--AWSReservedSSO_PowerUserAccess_9aa8e11a42202dfb_AwsSSOInlinePolicy" {
  name = "AwsSSOInlinePolicy"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": "iam:PassRole",
      "Effect": "Allow",
      "Resource": "arn:aws:iam::680135733856:role/Lab2-Lambda-Diagnostics-Execution-Role"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSReservedSSO_PowerUserAccess_9aa8e11a42202dfb"
}

resource "aws_iam_role_policy" "tfer--BedrockCircuitBreakerRole_CircuitBreakerAccessPolicy" {
  name = "CircuitBreakerAccessPolicy"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "dynamodb:GetItem",
        "dynamodb:PutItem"
      ],
      "Effect": "Allow",
      "Resource": "arn:aws:dynamodb:us-east-2:680135733856:table/BedrockCircuitBreakerState",
      "Sid": "DynamoDBCircuitBreakerStorage"
    },
    {
      "Action": [
        "lambda:InvokeFunction"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:lambda:us-east-2:680135733856:function:DynamicRoutingLambda",
        "arn:aws:lambda:us-east-2:680135733856:function:DynamicRoutingLambda:*"
      ],
      "Sid": "LambdaModelRoutingExecution"
    },
    {
      "Action": [
        "logs:CreateLogDelivery",
        "logs:GetLogDelivery",
        "logs:UpdateLogDelivery",
        "logs:DeleteLogDelivery",
        "logs:ListLogDeliveries",
        "logs:PutResourcePolicy",
        "logs:DescribeResourcePolicies",
        "logs:DescribeLogGroups"
      ],
      "Effect": "Allow",
      "Resource": "*",
      "Sid": "ExpressWorkflowCloudWatchLogging"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "BedrockCircuitBreakerRole"
}

resource "aws_iam_role_policy" "tfer--DynamicRoutingLambdaRole_BedrockInferenceAccess" {
  name = "BedrockInferenceAccess"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "bedrock:InvokeModel",
        "bedrock:InvokeModelWithResponseStream"
      ],
      "Effect": "Allow",
      "Resource": "*",
      "Sid": "BedrockConverseUnderlyingAccess"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "DynamicRoutingLambdaRole"
}
