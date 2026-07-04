locals {
  common_tags = {
    Project     = var.project_name
    ManagedBy   = "OpenTofu"
    Environment = "dev"
  }
}
