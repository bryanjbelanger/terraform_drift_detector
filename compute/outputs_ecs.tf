output "aws_ecs_cluster_tfer--hello-world-cluster_id" {
  value = "${aws_ecs_cluster.tfer--hello-world-cluster.id}"
}

output "aws_ecs_service_tfer--hello-world-cluster_hello-world-service_id" {
  value = "${aws_ecs_service.tfer--hello-world-cluster_hello-world-service.id}"
}

output "aws_ecs_task_definition_tfer--task-definition-002F-hello-world-task_id" {
  value = "${aws_ecs_task_definition.tfer--task-definition-002F-hello-world-task.id}"
}
