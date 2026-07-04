# For starting out, we will use a local backend.
# Once ready for production, this should be migrated to an S3 backend with DynamoDB locking.
terraform {
  backend "local" {
    path = "terraform.tfstate"
  }
}
