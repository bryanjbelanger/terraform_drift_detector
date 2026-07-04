resource "aws_iam_instance_profile" "tfer--EC2-SSM-Core-Role" {
  name = "EC2-SSM-Core-Role"
  path = "/"
  role = "EC2-SSM-Core-Role"
}

resource "aws_iam_instance_profile" "tfer--Lab3Role" {
  name = "Lab3Role"
  path = "/"
  role = "Lab3Role"
}
