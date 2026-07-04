resource "aws_route53_health_check" "tfer--16a7fd19-53cc-4ae4-b78f-025b84b22b40_HTTP" {
  disabled           = "false"
  enable_sni         = "false"
  failure_threshold  = "3"
  invert_healthcheck = "false"
  ip_address         = "3.129.13.36"
  measure_latency    = "false"
  port               = "80"
  regions            = ["us-east-1", "us-west-1", "us-west-2"]
  request_interval   = "30"
  resource_path      = "/"

  tags = {
    Name = "Primary-Server-Health-Check"
  }

  tags_all = {
    Name = "Primary-Server-Health-Check"
  }

  type = "HTTP"
}
