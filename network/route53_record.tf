resource "aws_route53_record" "tfer--Z077096313CQIOW0IFRXW_app-002E-devops-exam-002E-local-002E-_A_Primary-Endpoint" {
  failover_routing_policy {
    type = "PRIMARY"
  }

  health_check_id                  = "16a7fd19-53cc-4ae4-b78f-025b84b22b40"
  name                             = "app.devops-exam.local"
  records                          = ["3.129.13.36"]
  set_identifier                   = "Primary-Endpoint"
  ttl                              = "10"
  type                             = "A"
  zone_id                          = "${aws_route53_zone.tfer--Z077096313CQIOW0IFRXW_devops-exam-002E-local.zone_id}"
}

resource "aws_route53_record" "tfer--Z077096313CQIOW0IFRXW_app-002E-devops-exam-002E-local-002E-_A_Secondary-Endpoint" {
  failover_routing_policy {
    type = "SECONDARY"
  }

  name                             = "app.devops-exam.local"
  records                          = ["54.186.83.66"]
  set_identifier                   = "Secondary-Endpoint"
  ttl                              = "10"
  type                             = "A"
  zone_id                          = "${aws_route53_zone.tfer--Z077096313CQIOW0IFRXW_devops-exam-002E-local.zone_id}"
}

resource "aws_route53_record" "tfer--Z077096313CQIOW0IFRXW_devops-exam-002E-local-002E-_NS_" {
  name                             = "devops-exam.local"
  records                          = ["ns-0.awsdns-00.com.", "ns-1024.awsdns-00.org.", "ns-1536.awsdns-00.co.uk.", "ns-512.awsdns-00.net."]
  ttl                              = "172800"
  type                             = "NS"
  zone_id                          = "${aws_route53_zone.tfer--Z077096313CQIOW0IFRXW_devops-exam-002E-local.zone_id}"
}

resource "aws_route53_record" "tfer--Z077096313CQIOW0IFRXW_devops-exam-002E-local-002E-_SOA_" {
  name                             = "devops-exam.local"
  records                          = ["ns-1536.awsdns-00.co.uk. awsdns-hostmaster.amazon.com. 1 7200 900 1209600 86400"]
  ttl                              = "900"
  type                             = "SOA"
  zone_id                          = "${aws_route53_zone.tfer--Z077096313CQIOW0IFRXW_devops-exam-002E-local.zone_id}"
}
