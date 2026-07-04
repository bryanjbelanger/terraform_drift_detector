resource "aws_dynamodb_table" "tfer--BedrockCircuitBreakerState" {
  attribute {
    name = "CircuitId"
    type = "S"
  }

  billing_mode                = "PAY_PER_REQUEST"
  deletion_protection_enabled = "false"
  hash_key                    = "CircuitId"
  name                        = "BedrockCircuitBreakerState"

  point_in_time_recovery {
    enabled                 = "false"
    recovery_period_in_days = "0"
  }

  read_capacity  = "0"
  stream_enabled = "false"
  table_class    = "STANDARD"
  write_capacity = "0"
}
