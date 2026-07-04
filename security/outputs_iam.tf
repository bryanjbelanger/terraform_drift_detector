output "aws_iam_instance_profile_tfer--EC2-SSM-Core-Role_id" {
  value = "${aws_iam_instance_profile.tfer--EC2-SSM-Core-Role.id}"
}

output "aws_iam_instance_profile_tfer--Lab3Role_id" {
  value = "${aws_iam_instance_profile.tfer--Lab3Role.id}"
}

output "aws_iam_policy_tfer--AWSCodePipelineServiceRole-us-east-2-hello-world-pipeline_id" {
  value = "${aws_iam_policy.tfer--AWSCodePipelineServiceRole-us-east-2-hello-world-pipeline.id}"
}

output "aws_iam_policy_tfer--CodeBuildBasePolicy-hello-world-code-build-us-east-2_id" {
  value = "${aws_iam_policy.tfer--CodeBuildBasePolicy-hello-world-code-build-us-east-2.id}"
}

output "aws_iam_policy_tfer--CodeBuildBasePolicy-hello-world-test-us-east-2_id" {
  value = "${aws_iam_policy.tfer--CodeBuildBasePolicy-hello-world-test-us-east-2.id}"
}

output "aws_iam_policy_tfer--CodePipeline-CodeBuild-us-east-2-hello-world-pipeline_id" {
  value = "${aws_iam_policy.tfer--CodePipeline-CodeBuild-us-east-2-hello-world-pipeline.id}"
}

output "aws_iam_policy_tfer--CodePipeline-CodeConnections-us-east-2-hello-world-pipeline_id" {
  value = "${aws_iam_policy.tfer--CodePipeline-CodeConnections-us-east-2-hello-world-pipeline.id}"
}

output "aws_iam_policy_tfer--Lab3Logstream_id" {
  value = "${aws_iam_policy.tfer--Lab3Logstream.id}"
}

output "aws_iam_policy_tfer--S3PublicAccessRemediationPolicy_id" {
  value = "${aws_iam_policy.tfer--S3PublicAccessRemediationPolicy.id}"
}

output "aws_iam_role_policy_attachment_tfer--AWSCodePipelineServiceRole-us-east-2-hello-world-pipeline_AWSCodePipelineServiceRole-us-east-2-hello-world-pipeline_id" {
  value = "${aws_iam_role_policy_attachment.tfer--AWSCodePipelineServiceRole-us-east-2-hello-world-pipeline_AWSCodePipelineServiceRole-us-east-2-hello-world-pipeline.id}"
}

output "aws_iam_role_policy_attachment_tfer--AWSCodePipelineServiceRole-us-east-2-hello-world-pipeline_AmazonECS_FullAccess_id" {
  value = "${aws_iam_role_policy_attachment.tfer--AWSCodePipelineServiceRole-us-east-2-hello-world-pipeline_AmazonECS_FullAccess.id}"
}

output "aws_iam_role_policy_attachment_tfer--AWSCodePipelineServiceRole-us-east-2-hello-world-pipeline_CodePipeline-CodeBuild-us-east-2-hello-world-pipeline_id" {
  value = "${aws_iam_role_policy_attachment.tfer--AWSCodePipelineServiceRole-us-east-2-hello-world-pipeline_CodePipeline-CodeBuild-us-east-2-hello-world-pipeline.id}"
}

output "aws_iam_role_policy_attachment_tfer--AWSCodePipelineServiceRole-us-east-2-hello-world-pipeline_CodePipeline-CodeConnections-us-east-2-hello-world-pipeline_id" {
  value = "${aws_iam_role_policy_attachment.tfer--AWSCodePipelineServiceRole-us-east-2-hello-world-pipeline_CodePipeline-CodeConnections-us-east-2-hello-world-pipeline.id}"
}

output "aws_iam_role_policy_attachment_tfer--AWSConfigRemediation-S3PublicBlock-Role_S3PublicAccessRemediationPolicy_id" {
  value = "${aws_iam_role_policy_attachment.tfer--AWSConfigRemediation-S3PublicBlock-Role_S3PublicAccessRemediationPolicy.id}"
}

output "aws_iam_role_policy_attachment_tfer--AWSReservedSSO_AdministratorAccess_5742d903b9ec0aab_AdministratorAccess_id" {
  value = "${aws_iam_role_policy_attachment.tfer--AWSReservedSSO_AdministratorAccess_5742d903b9ec0aab_AdministratorAccess.id}"
}

output "aws_iam_role_policy_attachment_tfer--AWSReservedSSO_PowerUserAccess_9aa8e11a42202dfb_AmazonECS_FullAccess_id" {
  value = "${aws_iam_role_policy_attachment.tfer--AWSReservedSSO_PowerUserAccess_9aa8e11a42202dfb_AmazonECS_FullAccess.id}"
}

output "aws_iam_role_policy_attachment_tfer--AWSReservedSSO_PowerUserAccess_9aa8e11a42202dfb_IAMFullAccess_id" {
  value = "${aws_iam_role_policy_attachment.tfer--AWSReservedSSO_PowerUserAccess_9aa8e11a42202dfb_IAMFullAccess.id}"
}

output "aws_iam_role_policy_attachment_tfer--AWSReservedSSO_PowerUserAccess_9aa8e11a42202dfb_PowerUserAccess_id" {
  value = "${aws_iam_role_policy_attachment.tfer--AWSReservedSSO_PowerUserAccess_9aa8e11a42202dfb_PowerUserAccess.id}"
}

output "aws_iam_role_policy_attachment_tfer--AWSServiceRoleForAccessAnalyzer_AccessAnalyzerServiceRolePolicy_id" {
  value = "${aws_iam_role_policy_attachment.tfer--AWSServiceRoleForAccessAnalyzer_AccessAnalyzerServiceRolePolicy.id}"
}

output "aws_iam_role_policy_attachment_tfer--AWSServiceRoleForAmazonGuardDutyMalwareProtection_AmazonGuardDutyMalwareProtectionServiceRolePolicy_id" {
  value = "${aws_iam_role_policy_attachment.tfer--AWSServiceRoleForAmazonGuardDutyMalwareProtection_AmazonGuardDutyMalwareProtectionServiceRolePolicy.id}"
}

output "aws_iam_role_policy_attachment_tfer--AWSServiceRoleForAmazonGuardDuty_AmazonGuardDutyServiceRolePolicy_id" {
  value = "${aws_iam_role_policy_attachment.tfer--AWSServiceRoleForAmazonGuardDuty_AmazonGuardDutyServiceRolePolicy.id}"
}

output "aws_iam_role_policy_attachment_tfer--AWSServiceRoleForAmazonInspector2Agentless_AmazonInspector2AgentlessServiceRolePolicy_id" {
  value = "${aws_iam_role_policy_attachment.tfer--AWSServiceRoleForAmazonInspector2Agentless_AmazonInspector2AgentlessServiceRolePolicy.id}"
}

output "aws_iam_role_policy_attachment_tfer--AWSServiceRoleForAmazonInspector2_AmazonInspector2ServiceRolePolicy_id" {
  value = "${aws_iam_role_policy_attachment.tfer--AWSServiceRoleForAmazonInspector2_AmazonInspector2ServiceRolePolicy.id}"
}

output "aws_iam_role_policy_attachment_tfer--AWSServiceRoleForAmazonSSM_AmazonSSMServiceRolePolicy_id" {
  value = "${aws_iam_role_policy_attachment.tfer--AWSServiceRoleForAmazonSSM_AmazonSSMServiceRolePolicy.id}"
}

output "aws_iam_role_policy_attachment_tfer--AWSServiceRoleForAutoScaling_AutoScalingServiceRolePolicy_id" {
  value = "${aws_iam_role_policy_attachment.tfer--AWSServiceRoleForAutoScaling_AutoScalingServiceRolePolicy.id}"
}

output "aws_iam_role_policy_attachment_tfer--AWSServiceRoleForCloudWatchAlarms_ActionSSM_AWSServiceRoleForCloudWatchAlarmsActionSSMServiceRolePolicy_id" {
  value = "${aws_iam_role_policy_attachment.tfer--AWSServiceRoleForCloudWatchAlarms_ActionSSM_AWSServiceRoleForCloudWatchAlarmsActionSSMServiceRolePolicy.id}"
}

output "aws_iam_role_policy_attachment_tfer--AWSServiceRoleForConfigRemediation_AWSConfigRemediationServiceRolePolicy_id" {
  value = "${aws_iam_role_policy_attachment.tfer--AWSServiceRoleForConfigRemediation_AWSConfigRemediationServiceRolePolicy.id}"
}

output "aws_iam_role_policy_attachment_tfer--AWSServiceRoleForConfig_AWSConfigServiceRolePolicy_id" {
  value = "${aws_iam_role_policy_attachment.tfer--AWSServiceRoleForConfig_AWSConfigServiceRolePolicy.id}"
}

output "aws_iam_role_policy_attachment_tfer--AWSServiceRoleForECS_AmazonECSServiceRolePolicy_id" {
  value = "${aws_iam_role_policy_attachment.tfer--AWSServiceRoleForECS_AmazonECSServiceRolePolicy.id}"
}

output "aws_iam_role_policy_attachment_tfer--AWSServiceRoleForOrganizations_AWSOrganizationsServiceTrustPolicy_id" {
  value = "${aws_iam_role_policy_attachment.tfer--AWSServiceRoleForOrganizations_AWSOrganizationsServiceTrustPolicy.id}"
}

output "aws_iam_role_policy_attachment_tfer--AWSServiceRoleForRDS_AmazonRDSServiceRolePolicy_id" {
  value = "${aws_iam_role_policy_attachment.tfer--AWSServiceRoleForRDS_AmazonRDSServiceRolePolicy.id}"
}

output "aws_iam_role_policy_attachment_tfer--AWSServiceRoleForResourceExplorer_AWSResourceExplorerServiceRolePolicy_id" {
  value = "${aws_iam_role_policy_attachment.tfer--AWSServiceRoleForResourceExplorer_AWSResourceExplorerServiceRolePolicy.id}"
}

output "aws_iam_role_policy_attachment_tfer--AWSServiceRoleForSSO_AWSSSOServiceRolePolicy_id" {
  value = "${aws_iam_role_policy_attachment.tfer--AWSServiceRoleForSSO_AWSSSOServiceRolePolicy.id}"
}

output "aws_iam_role_policy_attachment_tfer--AWSServiceRoleForSecurityHubV2_AWSSecurityHubV2ServiceRolePolicy_id" {
  value = "${aws_iam_role_policy_attachment.tfer--AWSServiceRoleForSecurityHubV2_AWSSecurityHubV2ServiceRolePolicy.id}"
}

output "aws_iam_role_policy_attachment_tfer--AWSServiceRoleForSecurityHub_AWSSecurityHubServiceRolePolicy_id" {
  value = "${aws_iam_role_policy_attachment.tfer--AWSServiceRoleForSecurityHub_AWSSecurityHubServiceRolePolicy.id}"
}

output "aws_iam_role_policy_attachment_tfer--AWSServiceRoleForSupport_AWSSupportServiceRolePolicy_id" {
  value = "${aws_iam_role_policy_attachment.tfer--AWSServiceRoleForSupport_AWSSupportServiceRolePolicy.id}"
}

output "aws_iam_role_policy_attachment_tfer--AWSServiceRoleForSystemsManagerOpsDataSync_AWSSystemsManagerOpsDataSyncServiceRolePolicy_id" {
  value = "${aws_iam_role_policy_attachment.tfer--AWSServiceRoleForSystemsManagerOpsDataSync_AWSSystemsManagerOpsDataSyncServiceRolePolicy.id}"
}

output "aws_iam_role_policy_attachment_tfer--AWSServiceRoleForTrustedAdvisor_AWSTrustedAdvisorServiceRolePolicy_id" {
  value = "${aws_iam_role_policy_attachment.tfer--AWSServiceRoleForTrustedAdvisor_AWSTrustedAdvisorServiceRolePolicy.id}"
}

output "aws_iam_role_policy_attachment_tfer--DynamicRoutingLambdaRole_AWSLambdaBasicExecutionRole_id" {
  value = "${aws_iam_role_policy_attachment.tfer--DynamicRoutingLambdaRole_AWSLambdaBasicExecutionRole.id}"
}

output "aws_iam_role_policy_attachment_tfer--EC2-SSM-Core-Role_AmazonSSMManagedInstanceCore_id" {
  value = "${aws_iam_role_policy_attachment.tfer--EC2-SSM-Core-Role_AmazonSSMManagedInstanceCore.id}"
}

output "aws_iam_role_policy_attachment_tfer--Lab2-Lambda-Diagnostics-Execution-Role_AWSLambdaBasicExecutionRole_id" {
  value = "${aws_iam_role_policy_attachment.tfer--Lab2-Lambda-Diagnostics-Execution-Role_AWSLambdaBasicExecutionRole.id}"
}

output "aws_iam_role_policy_attachment_tfer--Lab3Role_Lab3Logstream_id" {
  value = "${aws_iam_role_policy_attachment.tfer--Lab3Role_Lab3Logstream.id}"
}

output "aws_iam_role_policy_attachment_tfer--codebuild-hello-world-code-build-service-role_AmazonEC2ContainerRegistryPowerUser_id" {
  value = "${aws_iam_role_policy_attachment.tfer--codebuild-hello-world-code-build-service-role_AmazonEC2ContainerRegistryPowerUser.id}"
}

output "aws_iam_role_policy_attachment_tfer--codebuild-hello-world-code-build-service-role_CodeBuildBasePolicy-hello-world-code-build-us-east-2_id" {
  value = "${aws_iam_role_policy_attachment.tfer--codebuild-hello-world-code-build-service-role_CodeBuildBasePolicy-hello-world-code-build-us-east-2.id}"
}

output "aws_iam_role_policy_attachment_tfer--codebuild-hello-world-test-service-role_CodeBuildBasePolicy-hello-world-test-us-east-2_id" {
  value = "${aws_iam_role_policy_attachment.tfer--codebuild-hello-world-test-service-role_CodeBuildBasePolicy-hello-world-test-us-east-2.id}"
}

output "aws_iam_role_policy_attachment_tfer--ecsTaskExecutionRole_AmazonECSTaskExecutionRolePolicy_id" {
  value = "${aws_iam_role_policy_attachment.tfer--ecsTaskExecutionRole_AmazonECSTaskExecutionRolePolicy.id}"
}

output "aws_iam_role_policy_attachment_tfer--ecsTaskRole_AWSXRayDaemonWriteAccess_id" {
  value = "${aws_iam_role_policy_attachment.tfer--ecsTaskRole_AWSXRayDaemonWriteAccess.id}"
}

output "aws_iam_role_policy_tfer--AWSReservedSSO_PowerUserAccess_9aa8e11a42202dfb_AwsSSOInlinePolicy_id" {
  value = "${aws_iam_role_policy.tfer--AWSReservedSSO_PowerUserAccess_9aa8e11a42202dfb_AwsSSOInlinePolicy.id}"
}

output "aws_iam_role_policy_tfer--BedrockCircuitBreakerRole_CircuitBreakerAccessPolicy_id" {
  value = "${aws_iam_role_policy.tfer--BedrockCircuitBreakerRole_CircuitBreakerAccessPolicy.id}"
}

output "aws_iam_role_policy_tfer--DynamicRoutingLambdaRole_BedrockInferenceAccess_id" {
  value = "${aws_iam_role_policy.tfer--DynamicRoutingLambdaRole_BedrockInferenceAccess.id}"
}

output "aws_iam_role_tfer--AWSCodePipelineServiceRole-us-east-2-hello-world-pipeline_id" {
  value = "${aws_iam_role.tfer--AWSCodePipelineServiceRole-us-east-2-hello-world-pipeline.id}"
}

output "aws_iam_role_tfer--AWSConfigRemediation-S3PublicBlock-Role_id" {
  value = "${aws_iam_role.tfer--AWSConfigRemediation-S3PublicBlock-Role.id}"
}

output "aws_iam_role_tfer--AWSReservedSSO_AdministratorAccess_5742d903b9ec0aab_id" {
  value = "${aws_iam_role.tfer--AWSReservedSSO_AdministratorAccess_5742d903b9ec0aab.id}"
}

output "aws_iam_role_tfer--AWSReservedSSO_PowerUserAccess_9aa8e11a42202dfb_id" {
  value = "${aws_iam_role.tfer--AWSReservedSSO_PowerUserAccess_9aa8e11a42202dfb.id}"
}

output "aws_iam_role_tfer--AWSServiceRoleForAccessAnalyzer_id" {
  value = "${aws_iam_role.tfer--AWSServiceRoleForAccessAnalyzer.id}"
}

output "aws_iam_role_tfer--AWSServiceRoleForAmazonGuardDutyMalwareProtection_id" {
  value = "${aws_iam_role.tfer--AWSServiceRoleForAmazonGuardDutyMalwareProtection.id}"
}

output "aws_iam_role_tfer--AWSServiceRoleForAmazonGuardDuty_id" {
  value = "${aws_iam_role.tfer--AWSServiceRoleForAmazonGuardDuty.id}"
}

output "aws_iam_role_tfer--AWSServiceRoleForAmazonInspector2Agentless_id" {
  value = "${aws_iam_role.tfer--AWSServiceRoleForAmazonInspector2Agentless.id}"
}

output "aws_iam_role_tfer--AWSServiceRoleForAmazonInspector2_id" {
  value = "${aws_iam_role.tfer--AWSServiceRoleForAmazonInspector2.id}"
}

output "aws_iam_role_tfer--AWSServiceRoleForAmazonSSM_id" {
  value = "${aws_iam_role.tfer--AWSServiceRoleForAmazonSSM.id}"
}

output "aws_iam_role_tfer--AWSServiceRoleForAutoScaling_id" {
  value = "${aws_iam_role.tfer--AWSServiceRoleForAutoScaling.id}"
}

output "aws_iam_role_tfer--AWSServiceRoleForCloudWatchAlarms_ActionSSM_id" {
  value = "${aws_iam_role.tfer--AWSServiceRoleForCloudWatchAlarms_ActionSSM.id}"
}

output "aws_iam_role_tfer--AWSServiceRoleForConfigRemediation_id" {
  value = "${aws_iam_role.tfer--AWSServiceRoleForConfigRemediation.id}"
}

output "aws_iam_role_tfer--AWSServiceRoleForConfig_id" {
  value = "${aws_iam_role.tfer--AWSServiceRoleForConfig.id}"
}

output "aws_iam_role_tfer--AWSServiceRoleForECS_id" {
  value = "${aws_iam_role.tfer--AWSServiceRoleForECS.id}"
}

output "aws_iam_role_tfer--AWSServiceRoleForOrganizations_id" {
  value = "${aws_iam_role.tfer--AWSServiceRoleForOrganizations.id}"
}

output "aws_iam_role_tfer--AWSServiceRoleForRDS_id" {
  value = "${aws_iam_role.tfer--AWSServiceRoleForRDS.id}"
}

output "aws_iam_role_tfer--AWSServiceRoleForResourceExplorer_id" {
  value = "${aws_iam_role.tfer--AWSServiceRoleForResourceExplorer.id}"
}

output "aws_iam_role_tfer--AWSServiceRoleForSSO_id" {
  value = "${aws_iam_role.tfer--AWSServiceRoleForSSO.id}"
}

output "aws_iam_role_tfer--AWSServiceRoleForSecurityHubV2_id" {
  value = "${aws_iam_role.tfer--AWSServiceRoleForSecurityHubV2.id}"
}

output "aws_iam_role_tfer--AWSServiceRoleForSecurityHub_id" {
  value = "${aws_iam_role.tfer--AWSServiceRoleForSecurityHub.id}"
}

output "aws_iam_role_tfer--AWSServiceRoleForSupport_id" {
  value = "${aws_iam_role.tfer--AWSServiceRoleForSupport.id}"
}

output "aws_iam_role_tfer--AWSServiceRoleForSystemsManagerOpsDataSync_id" {
  value = "${aws_iam_role.tfer--AWSServiceRoleForSystemsManagerOpsDataSync.id}"
}

output "aws_iam_role_tfer--AWSServiceRoleForTrustedAdvisor_id" {
  value = "${aws_iam_role.tfer--AWSServiceRoleForTrustedAdvisor.id}"
}

output "aws_iam_role_tfer--BedrockCircuitBreakerRole_id" {
  value = "${aws_iam_role.tfer--BedrockCircuitBreakerRole.id}"
}

output "aws_iam_role_tfer--DynamicRoutingLambdaRole_id" {
  value = "${aws_iam_role.tfer--DynamicRoutingLambdaRole.id}"
}

output "aws_iam_role_tfer--EC2-SSM-Core-Role_id" {
  value = "${aws_iam_role.tfer--EC2-SSM-Core-Role.id}"
}

output "aws_iam_role_tfer--Lab2-Lambda-Diagnostics-Execution-Role_id" {
  value = "${aws_iam_role.tfer--Lab2-Lambda-Diagnostics-Execution-Role.id}"
}

output "aws_iam_role_tfer--Lab3Role_id" {
  value = "${aws_iam_role.tfer--Lab3Role.id}"
}

output "aws_iam_role_tfer--codebuild-hello-world-code-build-service-role_id" {
  value = "${aws_iam_role.tfer--codebuild-hello-world-code-build-service-role.id}"
}

output "aws_iam_role_tfer--codebuild-hello-world-test-service-role_id" {
  value = "${aws_iam_role.tfer--codebuild-hello-world-test-service-role.id}"
}

output "aws_iam_role_tfer--ecsTaskExecutionRole_id" {
  value = "${aws_iam_role.tfer--ecsTaskExecutionRole.id}"
}

output "aws_iam_role_tfer--ecsTaskRole_id" {
  value = "${aws_iam_role.tfer--ecsTaskRole.id}"
}
