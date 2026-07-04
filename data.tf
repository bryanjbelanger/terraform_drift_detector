# Fetch the current AWS account identity
data "aws_caller_identity" "current" {}

# Fetch the current AWS region
data "aws_region" "current" {}
