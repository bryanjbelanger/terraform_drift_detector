resource "aws_network_interface" "tfer--eni-01d839fe0a7abd016" {
  description        = "VPC Endpoint Interface vpce-08752831a186f17ec"
  ipv4_prefix_count  = "0"
  ipv6_address_count = "0"
  ipv6_prefix_count  = "0"
  private_ip         = "172.31.45.223"
  private_ips        = ["172.31.45.223"]
  security_groups    = ["sg-0df701be43963f11e"]
  source_dest_check  = "true"
  subnet_id          = "subnet-0370370680d725a7d"
}

resource "aws_network_interface" "tfer--eni-08e936d751b7f58fa" {
  description        = "VPC Endpoint Interface vpce-08752831a186f17ec"
  ipv4_prefix_count  = "0"
  ipv6_address_count = "0"
  ipv6_prefix_count  = "0"
  private_ip         = "172.31.30.212"
  private_ips        = ["172.31.30.212"]
  security_groups    = ["sg-0df701be43963f11e"]
  source_dest_check  = "true"
  subnet_id          = "subnet-08b3354d4cc47c6eb"
}

resource "aws_network_interface" "tfer--eni-0a405e0f3f215884d" {
  description        = "arn:aws:ecs:us-east-2:680135733856:attachment/e66bbcfd-0f8a-4416-b2ba-378a9167dc6a"
  ipv4_prefix_count  = "0"
  ipv6_address_count = "0"
  ipv6_prefix_count  = "0"
  private_ip         = "172.31.0.145"
  private_ips        = ["172.31.0.145"]
  security_groups    = ["sg-0d09bb07058c32ea7"]
  source_dest_check  = "true"
  subnet_id          = "subnet-008abd5bc60ccc5c6"
}

resource "aws_network_interface" "tfer--eni-0eb5c33d4fe12bdb9" {
  description        = "VPC Endpoint Interface vpce-08752831a186f17ec"
  ipv4_prefix_count  = "0"
  ipv6_address_count = "0"
  ipv6_prefix_count  = "0"
  private_ip         = "172.31.9.160"
  private_ips        = ["172.31.9.160"]
  security_groups    = ["sg-0df701be43963f11e"]
  source_dest_check  = "true"
  subnet_id          = "subnet-008abd5bc60ccc5c6"
}
