resource "aws_ecs_service" "tfer--hello-world-cluster_hello-world-service" {
  availability_zone_rebalancing = "DISABLED"
  cluster                       = "hello-world-cluster"

  deployment_circuit_breaker {
    enable   = "false"
    rollback = "false"
  }

  deployment_controller {
    type = "ECS"
  }

  deployment_maximum_percent         = "200"
  deployment_minimum_healthy_percent = "100"
  desired_count                      = "1"
  enable_ecs_managed_tags            = "false"
  enable_execute_command             = "false"
  health_check_grace_period_seconds  = "0"
  launch_type                        = "FARGATE"
  name                               = "hello-world-service"

  network_configuration {
    assign_public_ip = "true"
    security_groups  = [aws_security_group.tfer--hello-world-ecs-sg_sg-0d09bb07058c32ea7.id]
    subnets          = [aws_subnet.tfer--subnet-008abd5bc60ccc5c6.id, aws_subnet.tfer--subnet-0370370680d725a7d.id, aws_subnet.tfer--subnet-08b3354d4cc47c6eb.id]
  }

  platform_version    = "LATEST"
  scheduling_strategy = "REPLICA"
  task_definition     = "arn:aws:ecs:us-east-2:680135733856:task-definition/hello-world-task:2"
}
