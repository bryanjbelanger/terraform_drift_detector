resource "aws_route53_zone" "tfer--Z077096313CQIOW0IFRXW_devops-exam-002E-local" {
  force_destroy = "false"
  name          = "devops-exam.local"

  vpc {
    vpc_id     = "vpc-0f997ba116182427f"
    vpc_region = "us-east-2"
  }
}
