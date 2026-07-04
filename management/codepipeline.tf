resource "aws_codepipeline" "tfer--hello-world-pipeline" {
  artifact_store {
    location = "codepipeline-us-east-2-4333da3d837b-4bd9-8755-43ef8ae57275"
    type     = "S3"
  }

  execution_mode = "QUEUED"
  name           = "hello-world-pipeline"
  pipeline_type  = "V2"
  role_arn       = "arn:aws:iam::680135733856:role/service-role/AWSCodePipelineServiceRole-us-east-2-hello-world-pipeline"

  stage {
    action {
      category = "Build"

      configuration = {
        ProjectName = "hello-world-code-build"
      }

      input_artifacts    = ["SourceArtifact"]
      name               = "Build"
      namespace          = "BuildVariables"
      output_artifacts   = ["BuildArtifact"]
      owner              = "AWS"
      provider           = "CodeBuild"
      region             = "us-east-2"
      run_order          = "1"
      timeout_in_minutes = "0"
      version            = "1"
    }

    name = "Build"

    on_failure {
      result = "RETRY"

      retry_configuration {
        retry_mode = "ALL_ACTIONS"
      }
    }
  }

  stage {
    action {
      category = "Build"

      configuration = {
        ProjectName = "hello-world-test"
      }

      input_artifacts    = ["SourceArtifact"]
      name               = "Run-Unit-Tests"
      owner              = "AWS"
      provider           = "CodeBuild"
      region             = "us-east-2"
      run_order          = "1"
      timeout_in_minutes = "0"
      version            = "1"
    }

    name = "Test"
  }

  stage {
    action {
      category = "Deploy"

      configuration = {
        ClusterName = "hello-world-cluster"
        FileName    = "imagedefinitions.json"
        ServiceName = "hello-world-service"
      }

      input_artifacts    = ["BuildArtifact"]
      name               = "Deploy"
      owner              = "AWS"
      provider           = "ECS"
      run_order          = "1"
      timeout_in_minutes = "0"
      version            = "1"
    }

    name = "Deploy"
  }

  stage {
    action {
      category = "Source"

      configuration = {
        BranchName           = "main"
        ConnectionArn        = "arn:aws:codeconnections:us-east-2:680135733856:connection/12cf4aee-ba48-4fe9-a6df-3a803c4a10eb"
        DetectChanges        = "true"
        FullRepositoryId     = "bryanjbelanger/devops_lab01"
        OutputArtifactFormat = "CODE_ZIP"
      }

      name               = "Source"
      namespace          = "SourceVariables"
      output_artifacts   = ["SourceArtifact"]
      owner              = "AWS"
      provider           = "CodeStarSourceConnection"
      region             = "us-east-2"
      run_order          = "1"
      timeout_in_minutes = "0"
      version            = "1"
    }

    name = "Source"

    on_failure {
      result = "RETRY"

      retry_configuration {
        retry_mode = "ALL_ACTIONS"
      }
    }
  }
}
