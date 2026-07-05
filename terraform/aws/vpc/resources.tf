resource "aws_vpc" "tfer--vpc-0e863acbff4b897f6" {
  assign_generated_ipv6_cidr_block     = "false"
  cidr_block                           = "10.0.0.0/16"
  enable_dns_hostnames                 = "true"
  enable_dns_support                   = "true"
  enable_network_address_usage_metrics = "false"
  instance_tenancy                     = "default"

  tags = {
    ManagedBy = "langchain-vpc-tool"
    Name      = "Tasty VPC"
  }

  tags_all = {
    ManagedBy = "langchain-vpc-tool"
    Name      = "Tasty VPC"
  }
}

resource "aws_vpc" "tfer--vpc-0f997ba116182427f" {
  assign_generated_ipv6_cidr_block     = "false"
  cidr_block                           = "172.31.0.0/16"
  enable_dns_hostnames                 = "true"
  enable_dns_support                   = "true"
  enable_network_address_usage_metrics = "false"
  instance_tenancy                     = "default"
}
