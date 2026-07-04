resource "aws_launch_template" "tfer--DOP-Lab2-Template" {
  default_version         = "1"
  disable_api_stop        = "false"
  disable_api_termination = "false"
  image_id                = "ami-078f95be0757084a3"
  instance_type           = "t3.micro"
  key_name                = "Bryan Mac Key"
  name                    = "DOP-Lab2-Template"

  network_interfaces {
    associate_public_ip_address = "true"
    device_index                = "0"
    ipv4_address_count          = "0"
    ipv4_prefix_count           = "0"
    ipv6_address_count          = "0"
    ipv6_prefix_count           = "0"
    network_card_index          = "0"
    security_groups             = ["sg-07046f8eef67694b2"]
  }
}
