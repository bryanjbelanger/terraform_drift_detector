resource "aws_lambda_function" "tfer--DynamicRoutingLambda" {
  architectures = ["x86_64"]

  ephemeral_storage {
    size = "512"
  }

  function_name = "DynamicRoutingLambda"
  handler       = "index.lambda_handler"
  layers        = ["arn:aws:lambda:us-east-2:728743619870:layer:AWS-AppConfig-Extension:273"]

  logging_config {
    log_format = "Text"
    log_group  = "/aws/lambda/DynamicRoutingLambda"
  }

  memory_size                    = "256"
  package_type                   = "Zip"
  reserved_concurrent_executions = "-1"
  role                           = "arn:aws:iam::680135733856:role/DynamicRoutingLambdaRole"
  runtime                        = "python3.11"
  skip_destroy                   = "false"
  timeout                        = "30"

  tracing_config {
    mode = "PassThrough"
  }
}

resource "aws_lambda_function" "tfer--Lab2-Diagnostics-Worker" {
  architectures = ["x86_64"]

  ephemeral_storage {
    size = "512"
  }

  function_name = "Lab2-Diagnostics-Worker"
  handler       = "lambda_function.lambda_handler"

  logging_config {
    log_format = "Text"
    log_group  = "/aws/lambda/Lab2-Diagnostics-Worker"
  }

  memory_size                    = "128"
  package_type                   = "Zip"
  reserved_concurrent_executions = "-1"
  role                           = "arn:aws:iam::680135733856:role/Lab2-Lambda-Diagnostics-Execution-Role"
  runtime                        = "python3.14"
  skip_destroy                   = "false"
  timeout                        = "3"

  tracing_config {
    mode = "PassThrough"
  }
}
