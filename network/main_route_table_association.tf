resource "aws_main_route_table_association" "tfer--vpc-0e863acbff4b897f6" {
  route_table_id = aws_route_table.tfer--rtb-04d747cf57aecde19.id
  vpc_id         = aws_vpc.tfer--vpc-0e863acbff4b897f6.id
}

resource "aws_main_route_table_association" "tfer--vpc-0f997ba116182427f" {
  route_table_id = aws_route_table.tfer--rtb-063eb58d99cc7b0a8.id
  vpc_id         = aws_vpc.tfer--vpc-0f997ba116182427f.id
}
