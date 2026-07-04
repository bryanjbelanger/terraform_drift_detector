resource "aws_codebuild_project" "tfer--hello-world-code-build" {
  artifacts {
    encryption_disabled    = "false"
    name                   = "hello-world-code-build"
    override_artifact_name = "false"
    packaging              = "NONE"
    type                   = "CODEPIPELINE"
  }

  badge_enabled = "false"
  build_timeout = "60"

  cache {
    type = "NO_CACHE"
  }

  encryption_key = "arn:aws:kms:us-east-2:680135733856:alias/aws/s3"

  environment {
    compute_type                = "BUILD_GENERAL1_MEDIUM"
    image                       = "aws/codebuild/amazonlinux-x86_64-standard:6.0"
    image_pull_credentials_type = "CODEBUILD"
    privileged_mode             = "true"
    type                        = "LINUX_CONTAINER"
  }

  logs_config {
    cloudwatch_logs {
      status = "ENABLED"
    }

    s3_logs {
      encryption_disabled = "false"
      status              = "DISABLED"
    }
  }

  name               = "hello-world-code-build"
  project_visibility = "PRIVATE"
  queued_timeout     = "480"
  service_role       = "arn:aws:iam::680135733856:role/service-role/codebuild-hello-world-code-build-service-role"

  source {
    buildspec           = "version: 0.2\n\nphases:\n  pre_build:\n    commands:\n      - echo \"Logging in to Amazon ECR...\"\n      - REGION=\"us-east-2\"\n      - ACCOUNT_ID=\"680135733856\"\n      - REPO_NAME=\"hello-world\"\n      - IMAGE_NAME=\"hello-alpine\"\n      - ECR_URI=\"${ACCOUNT_ID}.dkr.ecr.${REGION}.amazonaws.com/${REPO_NAME}\"\n      \n      # Log into ECR\n      - aws ecr get-login-password --region $REGION | docker login --username AWS --password-stdin $ACCOUNT_ID.dkr.ecr.$REGION.amazonaws.com\n      \n      # Create a unique tag using the GitHub commit hash\n      - COMMIT_HASH=$(echo $CODEBUILD_RESOLVED_SOURCE_VERSION | cut -c 1-7)\n      - IMAGE_TAG=${COMMIT_HASH:=latest}\n\n  build:\n    commands:\n      - echo \"Build started on `date`\"\n      - echo \"Building the Docker image...\"\n      \n      # Build and tag the image\n      - docker build --provenance=false -t $IMAGE_NAME:latest .\n      - docker tag $IMAGE_NAME:latest $ECR_URI:latest\n      - docker tag $IMAGE_NAME:latest $ECR_URI:$IMAGE_TAG\n\n  post_build:\n    commands:\n      - echo \"Build completed on `date`\"\n      - echo \"Pushing the Docker images to ECR...\"\n      \n      # Push both the 'latest' tag and the commit hash tag\n      - docker push $ECR_URI:latest\n      - docker push $ECR_URI:$IMAGE_TAG\n      \n      # Write out an imagedefinitions.json file (useful if you ever want to deploy this image to AWS ECS automatically)\n      - printf '[{\"name\":\"%s\",\"imageUri\":\"%s\"}]' \"$REPO_NAME\" \"$ECR_URI:$IMAGE_TAG\" > imagedefinitions.json\n\nartifacts:\n  files:\n    - imagedefinitions.json\n"
    git_clone_depth     = "0"
    insecure_ssl        = "false"
    report_build_status = "false"
    type                = "CODEPIPELINE"
  }
}

resource "aws_codebuild_project" "tfer--hello-world-test" {
  artifacts {
    encryption_disabled    = "false"
    name                   = "hello-world-test"
    override_artifact_name = "false"
    packaging              = "NONE"
    type                   = "CODEPIPELINE"
  }

  badge_enabled = "false"
  build_timeout = "60"

  cache {
    type = "NO_CACHE"
  }

  encryption_key = "arn:aws:kms:us-east-2:680135733856:alias/aws/s3"

  environment {
    compute_type                = "BUILD_GENERAL1_MEDIUM"
    image                       = "aws/codebuild/amazonlinux-x86_64-standard:6.0"
    image_pull_credentials_type = "CODEBUILD"
    privileged_mode             = "false"
    type                        = "LINUX_CONTAINER"
  }

  logs_config {
    cloudwatch_logs {
      status = "ENABLED"
    }

    s3_logs {
      encryption_disabled = "false"
      status              = "DISABLED"
    }
  }

  name               = "hello-world-test"
  project_visibility = "PRIVATE"
  queued_timeout     = "480"
  service_role       = "arn:aws:iam::680135733856:role/service-role/codebuild-hello-world-test-service-role"

  source {
    buildspec           = "buildspec-test.yml"
    git_clone_depth     = "0"
    insecure_ssl        = "false"
    report_build_status = "false"
    type                = "CODEPIPELINE"
  }
}
