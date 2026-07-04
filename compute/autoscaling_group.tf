resource "aws_autoscaling_group" "tfer--DOP-Lab2-ASG" {
  availability_zone_distribution {
    capacity_distribution_strategy = "balanced-best-effort"
  }

  availability_zones = ["us-east-2a", "us-east-2b", "us-east-2c"]
  capacity_rebalance = "false"

  capacity_reservation_specification {
    capacity_reservation_preference = "default"
  }

  default_cooldown          = "300"
  default_instance_warmup   = "0"
  desired_capacity          = "0"
  force_delete              = "false"
  health_check_grace_period = "300"
  health_check_type         = "EC2"

  launch_template {
    id      = "lt-0a10506738bc935b0"
    name    = "DOP-Lab2-Template"
    version = "$Default"
  }

  max_instance_lifetime     = "0"
  max_size                  = "2"
  metrics_granularity       = "1Minute"
  min_size                  = "0"
  name                      = "DOP-Lab2-ASG"
  protect_from_scale_in     = "false"
  service_linked_role_arn   = "arn:aws:iam::680135733856:role/aws-service-role/autoscaling.amazonaws.com/AWSServiceRoleForAutoScaling"
  vpc_zone_identifier       = [aws_subnet.tfer--subnet-008abd5bc60ccc5c6.id, aws_subnet.tfer--subnet-0370370680d725a7d.id, aws_subnet.tfer--subnet-08b3354d4cc47c6eb.id]
  wait_for_capacity_timeout = "10m"
}
