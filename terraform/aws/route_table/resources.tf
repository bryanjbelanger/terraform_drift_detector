resource "aws_route_table" "tfer--rtb-01fd5c495e367b7de" {
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = "igw-0f0c632231c1bf001"
  }

  tags = {
    ManagedBy = "langchain-vpc-tool"
    Name      = "my-vpc-public-rt"
  }

  tags_all = {
    ManagedBy = "langchain-vpc-tool"
    Name      = "my-vpc-public-rt"
  }

  vpc_id = "${data.terraform_remote_state.vpc.outputs.aws_vpc_tfer--vpc-0e863acbff4b897f6_id}"
}

resource "aws_route_table" "tfer--rtb-04d747cf57aecde19" {
  vpc_id = "${data.terraform_remote_state.vpc.outputs.aws_vpc_tfer--vpc-0e863acbff4b897f6_id}"
}

resource "aws_route_table" "tfer--rtb-063eb58d99cc7b0a8" {
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = "igw-0c05508bab7b7bc13"
  }

  vpc_id = "${data.terraform_remote_state.vpc.outputs.aws_vpc_tfer--vpc-0f997ba116182427f_id}"
}

resource "aws_route_table_association" "tfer--subnet-0a5af709311ca9e92" {
  route_table_id = "${data.terraform_remote_state.route_table.outputs.aws_route_table_tfer--rtb-01fd5c495e367b7de_id}"
  subnet_id      = "${data.terraform_remote_state.subnet.outputs.aws_subnet_tfer--subnet-0a5af709311ca9e92_id}"
}

resource "aws_route_table_association" "tfer--subnet-0a8f2c59ba2ea0e47" {
  route_table_id = "${data.terraform_remote_state.route_table.outputs.aws_route_table_tfer--rtb-01fd5c495e367b7de_id}"
  subnet_id      = "${data.terraform_remote_state.subnet.outputs.aws_subnet_tfer--subnet-0a8f2c59ba2ea0e47_id}"
}
