resource "aws_iam_role_policy_attachment" "tfer--AWSCodePipelineServiceRole-us-east-2-hello-world-pipeline_AWSCodePipelineServiceRole-us-east-2-hello-world-pipeline" {
  policy_arn = "arn:aws:iam::680135733856:policy/service-role/AWSCodePipelineServiceRole-us-east-2-hello-world-pipeline"
  role       = "AWSCodePipelineServiceRole-us-east-2-hello-world-pipeline"
}

resource "aws_iam_role_policy_attachment" "tfer--AWSCodePipelineServiceRole-us-east-2-hello-world-pipeline_AmazonECS_FullAccess" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonECS_FullAccess"
  role       = "AWSCodePipelineServiceRole-us-east-2-hello-world-pipeline"
}

resource "aws_iam_role_policy_attachment" "tfer--AWSCodePipelineServiceRole-us-east-2-hello-world-pipeline_CodePipeline-CodeBuild-us-east-2-hello-world-pipeline" {
  policy_arn = "arn:aws:iam::680135733856:policy/service-role/CodePipeline-CodeBuild-us-east-2-hello-world-pipeline"
  role       = "AWSCodePipelineServiceRole-us-east-2-hello-world-pipeline"
}

resource "aws_iam_role_policy_attachment" "tfer--AWSCodePipelineServiceRole-us-east-2-hello-world-pipeline_CodePipeline-CodeConnections-us-east-2-hello-world-pipeline" {
  policy_arn = "arn:aws:iam::680135733856:policy/service-role/CodePipeline-CodeConnections-us-east-2-hello-world-pipeline"
  role       = "AWSCodePipelineServiceRole-us-east-2-hello-world-pipeline"
}

resource "aws_iam_role_policy_attachment" "tfer--AWSConfigRemediation-S3PublicBlock-Role_S3PublicAccessRemediationPolicy" {
  policy_arn = "arn:aws:iam::680135733856:policy/S3PublicAccessRemediationPolicy"
  role       = "AWSConfigRemediation-S3PublicBlock-Role"
}

resource "aws_iam_role_policy_attachment" "tfer--AWSReservedSSO_AdministratorAccess_5742d903b9ec0aab_AdministratorAccess" {
  policy_arn = "arn:aws:iam::aws:policy/AdministratorAccess"
  role       = "AWSReservedSSO_AdministratorAccess_5742d903b9ec0aab"
}

resource "aws_iam_role_policy_attachment" "tfer--AWSReservedSSO_PowerUserAccess_9aa8e11a42202dfb_AmazonECS_FullAccess" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonECS_FullAccess"
  role       = "AWSReservedSSO_PowerUserAccess_9aa8e11a42202dfb"
}

resource "aws_iam_role_policy_attachment" "tfer--AWSReservedSSO_PowerUserAccess_9aa8e11a42202dfb_IAMFullAccess" {
  policy_arn = "arn:aws:iam::aws:policy/IAMFullAccess"
  role       = "AWSReservedSSO_PowerUserAccess_9aa8e11a42202dfb"
}

resource "aws_iam_role_policy_attachment" "tfer--AWSReservedSSO_PowerUserAccess_9aa8e11a42202dfb_PowerUserAccess" {
  policy_arn = "arn:aws:iam::aws:policy/PowerUserAccess"
  role       = "AWSReservedSSO_PowerUserAccess_9aa8e11a42202dfb"
}

resource "aws_iam_role_policy_attachment" "tfer--AWSServiceRoleForAccessAnalyzer_AccessAnalyzerServiceRolePolicy" {
  policy_arn = "arn:aws:iam::aws:policy/aws-service-role/AccessAnalyzerServiceRolePolicy"
  role       = "AWSServiceRoleForAccessAnalyzer"
}

resource "aws_iam_role_policy_attachment" "tfer--AWSServiceRoleForAmazonGuardDutyMalwareProtection_AmazonGuardDutyMalwareProtectionServiceRolePolicy" {
  policy_arn = "arn:aws:iam::aws:policy/aws-service-role/AmazonGuardDutyMalwareProtectionServiceRolePolicy"
  role       = "AWSServiceRoleForAmazonGuardDutyMalwareProtection"
}

resource "aws_iam_role_policy_attachment" "tfer--AWSServiceRoleForAmazonGuardDuty_AmazonGuardDutyServiceRolePolicy" {
  policy_arn = "arn:aws:iam::aws:policy/aws-service-role/AmazonGuardDutyServiceRolePolicy"
  role       = "AWSServiceRoleForAmazonGuardDuty"
}

resource "aws_iam_role_policy_attachment" "tfer--AWSServiceRoleForAmazonInspector2Agentless_AmazonInspector2AgentlessServiceRolePolicy" {
  policy_arn = "arn:aws:iam::aws:policy/aws-service-role/AmazonInspector2AgentlessServiceRolePolicy"
  role       = "AWSServiceRoleForAmazonInspector2Agentless"
}

resource "aws_iam_role_policy_attachment" "tfer--AWSServiceRoleForAmazonInspector2_AmazonInspector2ServiceRolePolicy" {
  policy_arn = "arn:aws:iam::aws:policy/aws-service-role/AmazonInspector2ServiceRolePolicy"
  role       = "AWSServiceRoleForAmazonInspector2"
}

resource "aws_iam_role_policy_attachment" "tfer--AWSServiceRoleForAmazonSSM_AmazonSSMServiceRolePolicy" {
  policy_arn = "arn:aws:iam::aws:policy/aws-service-role/AmazonSSMServiceRolePolicy"
  role       = "AWSServiceRoleForAmazonSSM"
}

resource "aws_iam_role_policy_attachment" "tfer--AWSServiceRoleForAutoScaling_AutoScalingServiceRolePolicy" {
  policy_arn = "arn:aws:iam::aws:policy/aws-service-role/AutoScalingServiceRolePolicy"
  role       = "AWSServiceRoleForAutoScaling"
}

resource "aws_iam_role_policy_attachment" "tfer--AWSServiceRoleForCloudWatchAlarms_ActionSSM_AWSServiceRoleForCloudWatchAlarmsActionSSMServiceRolePolicy" {
  policy_arn = "arn:aws:iam::aws:policy/aws-service-role/AWSServiceRoleForCloudWatchAlarmsActionSSMServiceRolePolicy"
  role       = "AWSServiceRoleForCloudWatchAlarms_ActionSSM"
}

resource "aws_iam_role_policy_attachment" "tfer--AWSServiceRoleForConfigRemediation_AWSConfigRemediationServiceRolePolicy" {
  policy_arn = "arn:aws:iam::aws:policy/aws-service-role/AWSConfigRemediationServiceRolePolicy"
  role       = "AWSServiceRoleForConfigRemediation"
}

resource "aws_iam_role_policy_attachment" "tfer--AWSServiceRoleForConfig_AWSConfigServiceRolePolicy" {
  policy_arn = "arn:aws:iam::aws:policy/aws-service-role/AWSConfigServiceRolePolicy"
  role       = "AWSServiceRoleForConfig"
}

resource "aws_iam_role_policy_attachment" "tfer--AWSServiceRoleForECS_AmazonECSServiceRolePolicy" {
  policy_arn = "arn:aws:iam::aws:policy/aws-service-role/AmazonECSServiceRolePolicy"
  role       = "AWSServiceRoleForECS"
}

resource "aws_iam_role_policy_attachment" "tfer--AWSServiceRoleForOrganizations_AWSOrganizationsServiceTrustPolicy" {
  policy_arn = "arn:aws:iam::aws:policy/aws-service-role/AWSOrganizationsServiceTrustPolicy"
  role       = "AWSServiceRoleForOrganizations"
}

resource "aws_iam_role_policy_attachment" "tfer--AWSServiceRoleForRDS_AmazonRDSServiceRolePolicy" {
  policy_arn = "arn:aws:iam::aws:policy/aws-service-role/AmazonRDSServiceRolePolicy"
  role       = "AWSServiceRoleForRDS"
}

resource "aws_iam_role_policy_attachment" "tfer--AWSServiceRoleForResourceExplorer_AWSResourceExplorerServiceRolePolicy" {
  policy_arn = "arn:aws:iam::aws:policy/aws-service-role/AWSResourceExplorerServiceRolePolicy"
  role       = "AWSServiceRoleForResourceExplorer"
}

resource "aws_iam_role_policy_attachment" "tfer--AWSServiceRoleForSSO_AWSSSOServiceRolePolicy" {
  policy_arn = "arn:aws:iam::aws:policy/aws-service-role/AWSSSOServiceRolePolicy"
  role       = "AWSServiceRoleForSSO"
}

resource "aws_iam_role_policy_attachment" "tfer--AWSServiceRoleForSecurityHubV2_AWSSecurityHubV2ServiceRolePolicy" {
  policy_arn = "arn:aws:iam::aws:policy/aws-service-role/AWSSecurityHubV2ServiceRolePolicy"
  role       = "AWSServiceRoleForSecurityHubV2"
}

resource "aws_iam_role_policy_attachment" "tfer--AWSServiceRoleForSecurityHub_AWSSecurityHubServiceRolePolicy" {
  policy_arn = "arn:aws:iam::aws:policy/aws-service-role/AWSSecurityHubServiceRolePolicy"
  role       = "AWSServiceRoleForSecurityHub"
}

resource "aws_iam_role_policy_attachment" "tfer--AWSServiceRoleForSupport_AWSSupportServiceRolePolicy" {
  policy_arn = "arn:aws:iam::aws:policy/aws-service-role/AWSSupportServiceRolePolicy"
  role       = "AWSServiceRoleForSupport"
}

resource "aws_iam_role_policy_attachment" "tfer--AWSServiceRoleForSystemsManagerOpsDataSync_AWSSystemsManagerOpsDataSyncServiceRolePolicy" {
  policy_arn = "arn:aws:iam::aws:policy/aws-service-role/AWSSystemsManagerOpsDataSyncServiceRolePolicy"
  role       = "AWSServiceRoleForSystemsManagerOpsDataSync"
}

resource "aws_iam_role_policy_attachment" "tfer--AWSServiceRoleForTrustedAdvisor_AWSTrustedAdvisorServiceRolePolicy" {
  policy_arn = "arn:aws:iam::aws:policy/aws-service-role/AWSTrustedAdvisorServiceRolePolicy"
  role       = "AWSServiceRoleForTrustedAdvisor"
}

resource "aws_iam_role_policy_attachment" "tfer--DynamicRoutingLambdaRole_AWSLambdaBasicExecutionRole" {
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
  role       = "DynamicRoutingLambdaRole"
}

resource "aws_iam_role_policy_attachment" "tfer--EC2-SSM-Core-Role_AmazonSSMManagedInstanceCore" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
  role       = "EC2-SSM-Core-Role"
}

resource "aws_iam_role_policy_attachment" "tfer--Lab2-Lambda-Diagnostics-Execution-Role_AWSLambdaBasicExecutionRole" {
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
  role       = "Lab2-Lambda-Diagnostics-Execution-Role"
}

resource "aws_iam_role_policy_attachment" "tfer--Lab3Role_Lab3Logstream" {
  policy_arn = "arn:aws:iam::680135733856:policy/Lab3Logstream"
  role       = "Lab3Role"
}

resource "aws_iam_role_policy_attachment" "tfer--codebuild-hello-world-code-build-service-role_AmazonEC2ContainerRegistryPowerUser" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryPowerUser"
  role       = "codebuild-hello-world-code-build-service-role"
}

resource "aws_iam_role_policy_attachment" "tfer--codebuild-hello-world-code-build-service-role_CodeBuildBasePolicy-hello-world-code-build-us-east-2" {
  policy_arn = "arn:aws:iam::680135733856:policy/service-role/CodeBuildBasePolicy-hello-world-code-build-us-east-2"
  role       = "codebuild-hello-world-code-build-service-role"
}

resource "aws_iam_role_policy_attachment" "tfer--codebuild-hello-world-test-service-role_CodeBuildBasePolicy-hello-world-test-us-east-2" {
  policy_arn = "arn:aws:iam::680135733856:policy/service-role/CodeBuildBasePolicy-hello-world-test-us-east-2"
  role       = "codebuild-hello-world-test-service-role"
}

resource "aws_iam_role_policy_attachment" "tfer--ecsTaskExecutionRole_AmazonECSTaskExecutionRolePolicy" {
  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy"
  role       = "ecsTaskExecutionRole"
}

resource "aws_iam_role_policy_attachment" "tfer--ecsTaskRole_AWSXRayDaemonWriteAccess" {
  policy_arn = "arn:aws:iam::aws:policy/AWSXRayDaemonWriteAccess"
  role       = "ecsTaskRole"
}
