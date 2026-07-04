variable "aws_region" {
  description = "The AWS region to deploy resources to"
  type        = string
  default     = "us-east-2"
}

variable "aws_profile" {
  description = "The AWS CLI profile to use"
  type        = string
  default     = "PUA"
}

variable "project_name" {
  description = "The name of the project"
  type        = string
  default     = "terraform-drift-detector"
}
