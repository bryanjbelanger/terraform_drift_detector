resource "aws_route_table_association" "tfer--subnet-0a5af709311ca9e92" {
  route_table_id = aws_route_table.tfer--rtb-01fd5c495e367b7de.id
  subnet_id      = aws_subnet.tfer--subnet-0a5af709311ca9e92.id
}

resource "aws_route_table_association" "tfer--subnet-0a8f2c59ba2ea0e47" {
  route_table_id = aws_route_table.tfer--rtb-01fd5c495e367b7de.id
  subnet_id      = aws_subnet.tfer--subnet-0a8f2c59ba2ea0e47.id
}
