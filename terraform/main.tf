terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.100.0"
    }
  }
}

provider "aws" {
  region = "us-east-2"
  profile = "PUA"
}

module "vpc" {
  source = "./aws/vpc"
}

module "subnet" {
  source = "./aws/subnet"
}

module "route_table" {
  source = "./aws/route_table"
}
