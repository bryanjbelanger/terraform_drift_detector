resource "aws_cloudwatch_log_group" "tfer---002F-aws-002F-codebuild-002F-hello-world-code-build" {
  log_group_class = "STANDARD"
  name            = "/aws/codebuild/hello-world-code-build"
  skip_destroy    = "false"
}

resource "aws_cloudwatch_log_group" "tfer---002F-aws-002F-codebuild-002F-hello-world-test" {
  log_group_class = "STANDARD"
  name            = "/aws/codebuild/hello-world-test"
  skip_destroy    = "false"
}

resource "aws_cloudwatch_log_group" "tfer---002F-aws-002F-events-002F-Lab2-Diagnostics-Target" {
  log_group_class   = "STANDARD"
  name              = "/aws/events/Lab2-Diagnostics-Target"
  retention_in_days = "1"
  skip_destroy      = "false"
}

resource "aws_cloudwatch_log_group" "tfer---002F-aws-002F-events-002F-SecurityHub-Alerts-Triage" {
  log_group_class   = "STANDARD"
  name              = "/aws/events/SecurityHub-Alerts-Triage"
  retention_in_days = "3"
  skip_destroy      = "false"
}

resource "aws_cloudwatch_log_group" "tfer---002F-aws-002F-lambda-002F-DynamicRoutingLambda" {
  log_group_class = "STANDARD"
  name            = "/aws/lambda/DynamicRoutingLambda"
  skip_destroy    = "false"
}

resource "aws_cloudwatch_log_group" "tfer---002F-ecs-002F-hello-world-task" {
  log_group_class   = "STANDARD"
  name              = "/ecs/hello-world-task"
  retention_in_days = "7"
  skip_destroy      = "false"
}
