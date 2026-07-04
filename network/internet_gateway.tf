resource "aws_internet_gateway" "tfer--igw-0c05508bab7b7bc13" {
  vpc_id = aws_vpc.tfer--vpc-0f997ba116182427f.id
}

resource "aws_internet_gateway" "tfer--igw-0f0c632231c1bf001" {
  tags = {
    ManagedBy = "langchain-vpc-tool"
    Name      = "my-vpc-igw"
  }

  tags_all = {
    ManagedBy = "langchain-vpc-tool"
    Name      = "my-vpc-igw"
  }

  vpc_id = aws_vpc.tfer--vpc-0e863acbff4b897f6.id
}
