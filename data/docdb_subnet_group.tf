resource "aws_docdb_subnet_group" "tfer--default" {
  description = "default"
  name        = "default"
  subnet_ids  = ["subnet-008abd5bc60ccc5c6", "subnet-0370370680d725a7d", "subnet-08b3354d4cc47c6eb"]
}
