resource "aws_default_network_acl" "tfer--acl-00f7511c148c9c78e" {
  egress {
    action     = "allow"
    cidr_block = "0.0.0.0/0"
    from_port  = "0"
    icmp_code  = "0"
    icmp_type  = "0"
    protocol   = "-1"
    rule_no    = "100"
    to_port    = "0"
  }

  ingress {
    action     = "allow"
    cidr_block = "0.0.0.0/0"
    from_port  = "0"
    icmp_code  = "0"
    icmp_type  = "0"
    protocol   = "-1"
    rule_no    = "100"
    to_port    = "0"
  }

  subnet_ids = [aws_subnet.tfer--subnet-0414d9dd1d7021ecc.id, aws_subnet.tfer--subnet-0a5af709311ca9e92.id, aws_subnet.tfer--subnet-0a8f2c59ba2ea0e47.id, aws_subnet.tfer--subnet-0cc7e19a7b5c6513a.id]
}

resource "aws_default_network_acl" "tfer--acl-0b08473f0d937a438" {
  egress {
    action     = "allow"
    cidr_block = "0.0.0.0/0"
    from_port  = "0"
    icmp_code  = "0"
    icmp_type  = "0"
    protocol   = "-1"
    rule_no    = "100"
    to_port    = "0"
  }

  ingress {
    action     = "allow"
    cidr_block = "0.0.0.0/0"
    from_port  = "0"
    icmp_code  = "0"
    icmp_type  = "0"
    protocol   = "-1"
    rule_no    = "100"
    to_port    = "0"
  }

  subnet_ids = [aws_subnet.tfer--subnet-008abd5bc60ccc5c6.id, aws_subnet.tfer--subnet-0370370680d725a7d.id, aws_subnet.tfer--subnet-08b3354d4cc47c6eb.id]
}
