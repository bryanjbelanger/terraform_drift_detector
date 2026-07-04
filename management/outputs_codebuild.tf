output "aws_codebuild_project_tfer--hello-world-code-build_id" {
  value = "${aws_codebuild_project.tfer--hello-world-code-build.id}"
}

output "aws_codebuild_project_tfer--hello-world-test_id" {
  value = "${aws_codebuild_project.tfer--hello-world-test.id}"
}
