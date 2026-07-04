resource "aws_db_subnet_group" "tfer--default" {
  description = "default"
  name        = "default"
  subnet_ids  = [aws_subnet.tfer--subnet-008abd5bc60ccc5c6.id, aws_subnet.tfer--subnet-0370370680d725a7d.id, aws_subnet.tfer--subnet-08b3354d4cc47c6eb.id]
}
