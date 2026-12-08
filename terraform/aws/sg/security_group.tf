resource "aws_security_group" "tfer--GuardDutyManagedSecurityGroup-vpc-0f997ba116182427f_sg-0df701be43963f11e" {
  description = "Associated with VPC-vpc-0f997ba116182427f and tagged as GuardDutyManaged"

  ingress {
    cidr_blocks = ["172.31.0.0/16"]
    description = "GuardDuty managed security group inbound rule associated with VPC vpc-0f997ba116182427f"
    from_port   = "443"
    protocol    = "tcp"
    self        = "false"
    to_port     = "443"
  }

  name = "GuardDutyManagedSecurityGroup-vpc-0f997ba116182427f"

  tags = {
    GuardDutyManaged = "true"
  }

  tags_all = {
    GuardDutyManaged = "true"
  }

  vpc_id = "vpc-0f997ba116182427f"
}

resource "aws_security_group" "tfer--default_sg-048cb2a5f29660829" {
  description = "default VPC security group"

  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = "0"
    protocol    = "-1"
    self        = "false"
    to_port     = "0"
  }

  ingress {
    from_port = "0"
    protocol  = "-1"
    self      = "true"
    to_port   = "0"
  }

  name   = "default"
  vpc_id = "vpc-0e863acbff4b897f6"
}

resource "aws_security_group" "tfer--default_sg-07046f8eef67694b2" {
  description = "default VPC security group"
  name        = "default"
  vpc_id      = "vpc-0f997ba116182427f"
}

resource "aws_security_group" "tfer--hello-world-ecs-sg_sg-0d09bb07058c32ea7" {
  description = "Security group for ECS tasks"

  egress {
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow all outbound traffic"
    from_port   = "0"
    protocol    = "-1"
    self        = "false"
    to_port     = "0"
  }

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow inbound HTTP on port 8080"
    from_port   = "8080"
    protocol    = "tcp"
    self        = "false"
    to_port     = "8080"
  }

  name   = "hello-world-ecs-sg"
  vpc_id = "vpc-0f997ba116182427f"
}
