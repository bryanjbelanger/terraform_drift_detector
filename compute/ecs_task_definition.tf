resource "aws_ecs_task_definition" "tfer--task-definition-002F-hello-world-task" {
  container_definitions    = "[{\"environment\":[],\"essential\":true,\"image\":\"680135733856.dkr.ecr.us-east-2.amazonaws.com/hello-world:latest\",\"logConfiguration\":{\"logDriver\":\"awslogs\",\"options\":{\"awslogs-region\":\"us-east-2\",\"awslogs-stream-prefix\":\"ecs\",\"awslogs-group\":\"/ecs/hello-world-task\"}},\"mountPoints\":[],\"name\":\"hello-world\",\"portMappings\":[{\"containerPort\":8080,\"hostPort\":8080,\"protocol\":\"tcp\"}],\"systemControls\":[],\"volumesFrom\":[]},{\"environment\":[],\"essential\":true,\"image\":\"public.ecr.aws/xray/aws-xray-daemon:latest\",\"mountPoints\":[],\"name\":\"xray-daemon\",\"portMappings\":[{\"containerPort\":2000,\"hostPort\":2000,\"protocol\":\"udp\"}],\"systemControls\":[],\"volumesFrom\":[]}]"
  cpu                      = "256"
  enable_fault_injection   = "false"
  execution_role_arn       = "arn:aws:iam::680135733856:role/ecsTaskExecutionRole"
  family                   = "hello-world-task"
  memory                   = "512"
  network_mode             = "awsvpc"
  requires_compatibilities = ["FARGATE"]
  task_role_arn            = "arn:aws:iam::680135733856:role/ecsTaskRole"
  track_latest             = "false"
}
