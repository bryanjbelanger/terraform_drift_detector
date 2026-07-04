resource "aws_iam_policy" "tfer--AWSCodePipelineServiceRole-us-east-2-hello-world-pipeline" {
  description = "Policy used in trust relationship with CodePipeline for service role"
  name        = "AWSCodePipelineServiceRole-us-east-2-hello-world-pipeline"
  path        = "/service-role/"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "s3:GetBucketVersioning",
        "s3:GetBucketAcl",
        "s3:GetBucketLocation"
      ],
      "Condition": {
        "StringEquals": {
          "aws:ResourceAccount": "680135733856"
        }
      },
      "Effect": "Allow",
      "Resource": [
        "arn:aws:s3:::codepipeline-us-east-2-4333da3d837b-4bd9-8755-43ef8ae57275"
      ],
      "Sid": "AllowS3BucketAccess"
    },
    {
      "Action": [
        "s3:PutObject",
        "s3:PutObjectAcl",
        "s3:GetObject",
        "s3:GetObjectVersion"
      ],
      "Condition": {
        "StringEquals": {
          "aws:ResourceAccount": "680135733856"
        }
      },
      "Effect": "Allow",
      "Resource": [
        "arn:aws:s3:::codepipeline-us-east-2-4333da3d837b-4bd9-8755-43ef8ae57275/*"
      ],
      "Sid": "AllowS3ObjectAccess"
    }
  ],
  "Version": "2012-10-17"
}
POLICY
}

resource "aws_iam_policy" "tfer--CodeBuildBasePolicy-hello-world-code-build-us-east-2" {
  description = "Policy used in trust relationship with CodeBuild"
  name        = "CodeBuildBasePolicy-hello-world-code-build-us-east-2"
  path        = "/service-role/"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "logs:CreateLogGroup",
        "logs:CreateLogStream",
        "logs:PutLogEvents"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:logs:us-east-2:680135733856:log-group:/aws/codebuild/hello-world-code-build",
        "arn:aws:logs:us-east-2:680135733856:log-group:/aws/codebuild/hello-world-code-build:*"
      ]
    },
    {
      "Action": [
        "s3:PutObject",
        "s3:GetObject",
        "s3:GetObjectVersion",
        "s3:GetBucketAcl",
        "s3:GetBucketLocation"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:s3:::codepipeline-us-east-2-*"
      ]
    },
    {
      "Action": [
        "codebuild:CreateReportGroup",
        "codebuild:CreateReport",
        "codebuild:UpdateReport",
        "codebuild:BatchPutTestCases",
        "codebuild:BatchPutCodeCoverages"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:codebuild:us-east-2:680135733856:report-group/hello-world-code-build-*"
      ]
    }
  ],
  "Version": "2012-10-17"
}
POLICY
}

resource "aws_iam_policy" "tfer--CodeBuildBasePolicy-hello-world-test-us-east-2" {
  description = "Policy used in trust relationship with CodeBuild"
  name        = "CodeBuildBasePolicy-hello-world-test-us-east-2"
  path        = "/service-role/"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "logs:CreateLogGroup",
        "logs:CreateLogStream",
        "logs:PutLogEvents"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:logs:us-east-2:680135733856:log-group:/aws/codebuild/hello-world-test",
        "arn:aws:logs:us-east-2:680135733856:log-group:/aws/codebuild/hello-world-test:*"
      ]
    },
    {
      "Action": [
        "s3:PutObject",
        "s3:GetObject",
        "s3:GetObjectVersion",
        "s3:GetBucketAcl",
        "s3:GetBucketLocation"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:s3:::codepipeline-us-east-2-*"
      ]
    },
    {
      "Action": [
        "codebuild:CreateReportGroup",
        "codebuild:CreateReport",
        "codebuild:UpdateReport",
        "codebuild:BatchPutTestCases",
        "codebuild:BatchPutCodeCoverages"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:codebuild:us-east-2:680135733856:report-group/hello-world-test-*"
      ]
    }
  ],
  "Version": "2012-10-17"
}
POLICY
}

resource "aws_iam_policy" "tfer--CodePipeline-CodeBuild-us-east-2-hello-world-pipeline" {
  description = "Policy used in trust relationship with CodePipeline for CodeBuild Action"
  name        = "CodePipeline-CodeBuild-us-east-2-hello-world-pipeline"
  path        = "/service-role/"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "codebuild:BatchGetBuilds",
        "codebuild:StartBuild",
        "codebuild:BatchGetBuildBatches",
        "codebuild:StartBuildBatch"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:codebuild:*:680135733856:project/hello-world-code-build",
        "arn:aws:codebuild:*:680135733856:project/hello-world-test"
      ]
    }
  ],
  "Version": "2012-10-17"
}
POLICY
}

resource "aws_iam_policy" "tfer--CodePipeline-CodeConnections-us-east-2-hello-world-pipeline" {
  description = "Policy used in trust relationship with CodePipeline for CodeConnections Action"
  name        = "CodePipeline-CodeConnections-us-east-2-hello-world-pipeline"
  path        = "/service-role/"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "codeconnections:UseConnection",
        "codestar-connections:UseConnection"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:codestar-connections:*:680135733856:connection/12cf4aee-ba48-4fe9-a6df-3a803c4a10eb",
        "arn:aws:codeconnections:*:680135733856:connection/12cf4aee-ba48-4fe9-a6df-3a803c4a10eb"
      ]
    }
  ],
  "Version": "2012-10-17"
}
POLICY
}

resource "aws_iam_policy" "tfer--Lab3Logstream" {
  name = "Lab3Logstream"
  path = "/"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "logs:PutLogEvents",
        "logs:CreateLogStream",
        "ssm:GetParameter",
        "logs:CreateLogGroup",
        "logs:PutRetentionPolicy",
        "logs:DescribeLogGroups"
      ],
      "Effect": "Allow",
      "Resource": [
        "*"
      ],
      "Sid": "Lab3Logstream"
    }
  ],
  "Version": "2012-10-17"
}
POLICY
}

resource "aws_iam_policy" "tfer--S3PublicAccessRemediationPolicy" {
  name = "S3PublicAccessRemediationPolicy"
  path = "/"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "s3:PutBucketPublicAccessBlock",
        "s3:GetBucketPublicAccessBlock"
      ],
      "Effect": "Allow",
      "Resource": "*"
    }
  ],
  "Version": "2012-10-17"
}
POLICY
}
