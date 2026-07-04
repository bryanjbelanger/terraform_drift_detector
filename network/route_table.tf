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

  vpc_id = aws_vpc.tfer--vpc-0e863acbff4b897f6.id
}

resource "aws_route_table" "tfer--rtb-04d747cf57aecde19" {
  vpc_id = aws_vpc.tfer--vpc-0e863acbff4b897f6.id
}

resource "aws_route_table" "tfer--rtb-063eb58d99cc7b0a8" {
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = "igw-0c05508bab7b7bc13"
  }

  vpc_id = aws_vpc.tfer--vpc-0f997ba116182427f.id
}
