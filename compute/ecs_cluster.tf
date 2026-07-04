resource "aws_ecs_cluster" "tfer--hello-world-cluster" {
  name = "hello-world-cluster"

  setting {
    name  = "containerInsights"
    value = "disabled"
  }
}
