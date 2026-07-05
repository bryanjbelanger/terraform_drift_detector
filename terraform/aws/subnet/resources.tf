resource "aws_subnet" "tfer--subnet-008abd5bc60ccc5c6" {
  assign_ipv6_address_on_creation                = "false"
  cidr_block                                     = "172.31.0.0/20"
  enable_dns64                                   = "false"
  enable_resource_name_dns_a_record_on_launch    = "false"
  enable_resource_name_dns_aaaa_record_on_launch = "false"
  ipv6_native                                    = "false"
  map_public_ip_on_launch                        = "true"
  private_dns_hostname_type_on_launch            = "ip-name"
  vpc_id                                         = "${data.terraform_remote_state.vpc.outputs.aws_vpc_tfer--vpc-0f997ba116182427f_id}"
}

resource "aws_subnet" "tfer--subnet-0370370680d725a7d" {
  assign_ipv6_address_on_creation                = "false"
  cidr_block                                     = "172.31.32.0/20"
  enable_dns64                                   = "false"
  enable_resource_name_dns_a_record_on_launch    = "false"
  enable_resource_name_dns_aaaa_record_on_launch = "false"
  ipv6_native                                    = "false"
  map_public_ip_on_launch                        = "true"
  private_dns_hostname_type_on_launch            = "ip-name"
  vpc_id                                         = "${data.terraform_remote_state.vpc.outputs.aws_vpc_tfer--vpc-0f997ba116182427f_id}"
}

resource "aws_subnet" "tfer--subnet-0414d9dd1d7021ecc" {
  assign_ipv6_address_on_creation                = "false"
  cidr_block                                     = "10.0.10.0/24"
  enable_dns64                                   = "false"
  enable_resource_name_dns_a_record_on_launch    = "false"
  enable_resource_name_dns_aaaa_record_on_launch = "false"
  ipv6_native                                    = "false"
  map_public_ip_on_launch                        = "false"
  private_dns_hostname_type_on_launch            = "ip-name"

  tags = {
    ManagedBy = "langchain-vpc-tool"
    Name      = "my-vpc-private-subnet-1"
    Type      = "private"
  }

  tags_all = {
    ManagedBy = "langchain-vpc-tool"
    Name      = "my-vpc-private-subnet-1"
    Type      = "private"
  }

  vpc_id = "${data.terraform_remote_state.vpc.outputs.aws_vpc_tfer--vpc-0e863acbff4b897f6_id}"
}

resource "aws_subnet" "tfer--subnet-08b3354d4cc47c6eb" {
  assign_ipv6_address_on_creation                = "false"
  cidr_block                                     = "172.31.16.0/20"
  enable_dns64                                   = "false"
  enable_resource_name_dns_a_record_on_launch    = "false"
  enable_resource_name_dns_aaaa_record_on_launch = "false"
  ipv6_native                                    = "false"
  map_public_ip_on_launch                        = "true"
  private_dns_hostname_type_on_launch            = "ip-name"
  vpc_id                                         = "${data.terraform_remote_state.vpc.outputs.aws_vpc_tfer--vpc-0f997ba116182427f_id}"
}

resource "aws_subnet" "tfer--subnet-0a5af709311ca9e92" {
  assign_ipv6_address_on_creation                = "false"
  cidr_block                                     = "10.0.1.0/24"
  enable_dns64                                   = "false"
  enable_resource_name_dns_a_record_on_launch    = "false"
  enable_resource_name_dns_aaaa_record_on_launch = "false"
  ipv6_native                                    = "false"
  map_public_ip_on_launch                        = "false"
  private_dns_hostname_type_on_launch            = "ip-name"

  tags = {
    ManagedBy = "langchain-vpc-tool"
    Name      = "my-vpc-public-subnet-1"
    Type      = "public"
  }

  tags_all = {
    ManagedBy = "langchain-vpc-tool"
    Name      = "my-vpc-public-subnet-1"
    Type      = "public"
  }

  vpc_id = "${data.terraform_remote_state.vpc.outputs.aws_vpc_tfer--vpc-0e863acbff4b897f6_id}"
}

resource "aws_subnet" "tfer--subnet-0a8f2c59ba2ea0e47" {
  assign_ipv6_address_on_creation                = "false"
  cidr_block                                     = "10.0.2.0/24"
  enable_dns64                                   = "false"
  enable_resource_name_dns_a_record_on_launch    = "false"
  enable_resource_name_dns_aaaa_record_on_launch = "false"
  ipv6_native                                    = "false"
  map_public_ip_on_launch                        = "false"
  private_dns_hostname_type_on_launch            = "ip-name"

  tags = {
    ManagedBy = "langchain-vpc-tool"
    Name      = "my-vpc-public-subnet-2"
    Type      = "public"
  }

  tags_all = {
    ManagedBy = "langchain-vpc-tool"
    Name      = "my-vpc-public-subnet-2"
    Type      = "public"
  }

  vpc_id = "${data.terraform_remote_state.vpc.outputs.aws_vpc_tfer--vpc-0e863acbff4b897f6_id}"
}

resource "aws_subnet" "tfer--subnet-0cc7e19a7b5c6513a" {
  assign_ipv6_address_on_creation                = "false"
  cidr_block                                     = "10.0.20.0/24"
  enable_dns64                                   = "false"
  enable_resource_name_dns_a_record_on_launch    = "false"
  enable_resource_name_dns_aaaa_record_on_launch = "false"
  ipv6_native                                    = "false"
  map_public_ip_on_launch                        = "false"
  private_dns_hostname_type_on_launch            = "ip-name"

  tags = {
    ManagedBy = "langchain-vpc-tool"
    Name      = "my-vpc-private-subnet-2"
    Type      = "private"
  }

  tags_all = {
    ManagedBy = "langchain-vpc-tool"
    Name      = "my-vpc-private-subnet-2"
    Type      = "private"
  }

  vpc_id = "${data.terraform_remote_state.vpc.outputs.aws_vpc_tfer--vpc-0e863acbff4b897f6_id}"
}
