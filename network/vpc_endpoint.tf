resource "aws_vpc_endpoint" "tfer--vpce-08752831a186f17ec" {
  dns_options {
    dns_record_ip_type                             = "ipv4"
    private_dns_only_for_inbound_resolver_endpoint = "false"
  }

  ip_address_type     = "ipv4"
  policy              = "{\"Statement\":[{\"Action\":\"*\",\"Effect\":\"Allow\",\"Principal\":\"*\",\"Resource\":\"*\"},{\"Action\":\"*\",\"Condition\":{\"StringNotEquals\":{\"aws:PrincipalAccount\":\"680135733856\"}},\"Effect\":\"Deny\",\"Principal\":\"*\",\"Resource\":\"*\"}],\"Version\":\"2012-10-17\"}"
  private_dns_enabled = "true"
  security_group_ids  = ["sg-0df701be43963f11e"]
  service_name        = "com.amazonaws.us-east-2.guardduty-data"
  service_region      = "us-east-2"

  subnet_configuration {
    ipv4      = "172.31.30.212"
    subnet_id = "subnet-08b3354d4cc47c6eb"
  }

  subnet_configuration {
    ipv4      = "172.31.45.223"
    subnet_id = "subnet-0370370680d725a7d"
  }

  subnet_configuration {
    ipv4      = "172.31.9.160"
    subnet_id = "subnet-008abd5bc60ccc5c6"
  }

  subnet_ids = ["subnet-008abd5bc60ccc5c6", "subnet-0370370680d725a7d", "subnet-08b3354d4cc47c6eb"]

  tags = {
    GuardDutyManaged = "true"
  }

  tags_all = {
    GuardDutyManaged = "true"
  }

  vpc_endpoint_type = "Interface"
  vpc_id            = "vpc-0f997ba116182427f"
}
