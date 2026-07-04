resource "aws_config_config_rule" "tfer--s3-bucket-level-public-access-prohibited" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if S3 buckets are publicly accessible. The rule is NON_COMPLIANT if an S3 bucket is not listed in the excludedPublicBuckets parameter and bucket level settings are public."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "s3-bucket-level-public-access-prohibited"

  scope {
    compliance_resource_types = ["AWS::S3::Bucket"]
  }

  source {
    owner             = "AWS"
    source_identifier = "S3_BUCKET_LEVEL_PUBLIC_ACCESS_PROHIBITED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-access-keys-rotated-f855e770" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether the active access keys are rotated within the number of days specified in maxAccessKeyAge"

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{\"maxAccessKeyAge\":\"90\"}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-access-keys-rotated-f855e770"

  source {
    owner             = "AWS"
    source_identifier = "ACCESS_KEYS_ROTATED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-acm-certificate-expiration-check-614ebad8" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Imported ACM certificates should be renewed within the number of days specified."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{\"daysToExpiration\":\"30\"}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-acm-certificate-expiration-check-614ebad8"

  scope {
    compliance_resource_types = ["AWS::ACM::Certificate"]
  }

  source {
    owner             = "AWS"
    source_identifier = "ACM_CERTIFICATE_EXPIRATION_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-acm-certificate-rsa-check-92e53c0f" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if RSA certificates managed by AWS Certificate Manager (ACM) have a key length of at least '2048' bits. The rule is NON_COMPLIANT if the minimum key length is less than 2048 bits."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-acm-certificate-rsa-check-92e53c0f"

  scope {
    compliance_resource_types = ["AWS::ACM::Certificate"]
  }

  source {
    owner             = "AWS"
    source_identifier = "ACM_CERTIFICATE_RSA_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-acm-pca-root-ca-disabled-e10e0703" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if AWS Private Certificate Authority (AWS Private CA) has a root CA that is disabled. The rule is NON_COMPLIANT for root CAs with status that is not DISABLED."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "TwentyFour_Hours"
  name                        = "securityhub-acm-pca-root-ca-disabled-e10e0703"

  source {
    owner             = "AWS"
    source_identifier = "ACM_PCA_ROOT_CA_DISABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-alb-desync-mode-check-3b6f5e52" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether the Application Load Balancer is configured defensive or strictest de-sync mitigation mode. This control fails if the Application Load Balancer is not configured with defensive or strictest desync mitigation mode."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{\"desyncMode\":\"defensive,strictest\"}"
  name             = "securityhub-alb-desync-mode-check-3b6f5e52"

  scope {
    compliance_resource_types = ["AWS::ElasticLoadBalancingV2::LoadBalancer"]
  }

  source {
    owner             = "AWS"
    source_identifier = "ALB_DESYNC_MODE_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-alb-http-drop-invalid-header-enabled-e04ea31a" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if rule evaluates Application Load Balancers (ALBs) to ensure they are configured to drop http headers. The rule is NON_COMPLIANT if the value of routing.http.drop_invalid_header_fields.enabled is set to false."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-alb-http-drop-invalid-header-enabled-e04ea31a"

  scope {
    compliance_resource_types = ["AWS::ElasticLoadBalancingV2::LoadBalancer"]
  }

  source {
    owner             = "AWS"
    source_identifier = "ALB_HTTP_DROP_INVALID_HEADER_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-alb-http-to-https-redirection-check-17dd667d" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether HTTP to HTTPS redirection is configured on all HTTP listeners of Application Load Balancers. The rule is NON_COMPLIANT if one or more HTTP listeners of Application Load Balancers do not have HTTP to HTTPS redirection configured."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-alb-http-to-https-redirection-check-17dd667d"

  source {
    owner             = "AWS"
    source_identifier = "ALB_HTTP_TO_HTTPS_REDIRECTION_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-api-gw-associated-with-waf-6babbf38" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks to see if an API Gateway stage is using an AWS WAF Web ACL. This control fails if an AWS WAF Web ACL is not attached to a REST API Gateway stage."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-api-gw-associated-with-waf-6babbf38"

  scope {
    compliance_resource_types = ["AWS::ApiGateway::Stage"]
  }

  source {
    owner             = "AWS"
    source_identifier = "API_GW_ASSOCIATED_WITH_WAF"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-api-gw-cache-encrypted-ae24c39c" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether all methods in Amazon API Gateway REST API stages that have cache enabled are encrypted. The control fails if any method in API Gateway REST API stage is configured to cache and the cache is not encrypted."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{\"version\":\"1.1\"}"
  name             = "securityhub-api-gw-cache-encrypted-ae24c39c"

  scope {
    compliance_resource_types = ["AWS::ApiGateway::Stage"]
  }

  source {
    owner = "CUSTOM_LAMBDA"

    source_detail {
      event_source = "aws.config"
      message_type = "ConfigurationItemChangeNotification"
    }

    source_detail {
      event_source = "aws.config"
      message_type = "OversizedConfigurationItemChangeNotification"
    }

    source_identifier = "arn:aws:lambda:us-east-2:464133133330:function:SecurityHubConfigRule"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-api-gw-execution-logging-enabled-e4a70c30" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks that all stages in Amazon API Gateway REST and WebSocket APIs have logging enabled. The rule is NON_COMPLIANT if logging is not enabled. The rule is NON_COMPLIANT if loggingLevel is neither ERROR nor INFO."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-api-gw-execution-logging-enabled-e4a70c30"

  scope {
    compliance_resource_types = ["AWS::ApiGateway::Stage", "AWS::ApiGatewayV2::Stage"]
  }

  source {
    owner             = "AWS"
    source_identifier = "API_GW_EXECUTION_LOGGING_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-api-gw-ssl-enabled-e4f09110" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if a REST API stage uses an Secure Sockets Layer (SSL) certificate. This rule is NON_COMPLIANT if the REST API stage does not have an associated SSL certificate."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-api-gw-ssl-enabled-e4f09110"

  scope {
    compliance_resource_types = ["AWS::ApiGateway::Stage"]
  }

  source {
    owner             = "AWS"
    source_identifier = "API_GW_SSL_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-api-gw-xray-enabled-000caddb" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if AWS X-Ray tracing is enabled on Amazon API Gateway REST APIs. The rule is COMPLIANT if X-Ray tracing is enabled and NON_COMPLIANT otherwise."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-api-gw-xray-enabled-000caddb"

  scope {
    compliance_resource_types = ["AWS::ApiGateway::Stage"]
  }

  source {
    owner             = "AWS"
    source_identifier = "API_GW_XRAY_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-api-gwv2-access-logs-enabled-d4f10c4d" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if Amazon API Gateway V2 stages have access logging enabled.The rule is NON_COMPLIANT if 'accessLogSettings' is not present in Stage configuration."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-api-gwv2-access-logs-enabled-d4f10c4d"

  scope {
    compliance_resource_types = ["AWS::ApiGatewayV2::Stage"]
  }

  source {
    owner             = "AWS"
    source_identifier = "API_GWV2_ACCESS_LOGS_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-api-gwv2-authorization-type-configured-770d670d" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if Amazon API Gatewayv2 API routes have an authorization type set. This rule is NON_COMPLIANT if the authorization type is NONE."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-api-gwv2-authorization-type-configured-770d670d"

  source {
    owner             = "AWS"
    source_identifier = "API_GWV2_AUTHORIZATION_TYPE_CONFIGURED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-apigateway-domain-name-tls-check-4870b1e8" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if API Gateway domain names use TLS 1.2 or later. The rule is NON_COMPLIANT if the security policy for a domain name is set to TLS 1.0."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{\"allowedSecurityPolicies\":\"SecurityPolicy_TLS13_1_3_2025_09, SecurityPolicy_TLS13_1_3_FIPS_2025_09, SecurityPolicy_TLS13_1_2_PFS_PQ_2025_09, SecurityPolicy_TLS13_2025_EDGE, SecurityPolicy_TLS12_PFS_2025_EDGE\"}"
  name             = "securityhub-apigateway-domain-name-tls-check-4870b1e8"

  scope {
    compliance_resource_types = ["AWS::ApiGateway::DomainName"]
  }

  source {
    owner             = "AWS"
    source_identifier = "APIGATEWAY_DOMAIN_NAME_TLS_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-apigatewayv2-integration-private-https-enabled-f966333c" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if API Gateway V2 private integration traffic uses HTTPS. The rule is NON_COMPLIANT if a private integration uses HTTP instead of HTTPS."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-apigatewayv2-integration-private-https-enabled-f966333c"

  scope {
    compliance_resource_types = ["AWS::ApiGatewayV2::Integration"]
  }

  source {
    owner             = "AWS"
    source_identifier = "APIGATEWAYV2_INTEGRATION_PRIVATE_HTTPS_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-appsync-authorization-check-484b3c5f" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if an AWS AppSync API is using allowed authorization mechanisms. The rule is NON_COMPLIANT if an unapproved authorization mechanism is being used."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{\"AllowedAuthorizationTypes\":\"AWS_LAMBDA,AWS_IAM,OPENID_CONNECT,AMAZON_COGNITO_USER_POOLS\"}"
  name             = "securityhub-appsync-authorization-check-484b3c5f"

  scope {
    compliance_resource_types = ["AWS::AppSync::GraphQLApi"]
  }

  source {
    owner             = "AWS"
    source_identifier = "APPSYNC_AUTHORIZATION_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-appsync-logging-enabled-9de66d25" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if an AWS AppSync API has logging enabled. The rule is NON_COMPLIANT if logging is not enabled, or 'fieldLogLevel' is neither ERROR nor ALL."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-appsync-logging-enabled-9de66d25"

  scope {
    compliance_resource_types = ["AWS::AppSync::GraphQLApi"]
  }

  source {
    owner             = "AWS"
    source_identifier = "APPSYNC_LOGGING_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-athena-workgroup-logging-enabled-4adf1667" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if Athena WorkGroup has logging enabled. The rule is NON_COMPLIANT if Athena WorkGroup does not have logging enabled"

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-athena-workgroup-logging-enabled-4adf1667"

  scope {
    compliance_resource_types = ["AWS::Athena::WorkGroup"]
  }

  source {
    owner             = "AWS"
    source_identifier = "ATHENA_WORKGROUP_LOGGING_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-aurora-mysql-backtracking-enabled-c0828a68" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks if Amazon Aurora clusters have backtracking enabled."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-aurora-mysql-backtracking-enabled-c0828a68"

  scope {
    compliance_resource_types = ["AWS::RDS::DBCluster"]
  }

  source {
    owner             = "AWS"
    source_identifier = "AURORA_MYSQL_BACKTRACKING_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-aurora-mysql-cluster-audit-logging-2368678a" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if Amazon Aurora MySQL DB clusters have audit logging enabled. The rule is NON_COMPLIANT if a DB cluster does not have audit logging enabled."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-aurora-mysql-cluster-audit-logging-2368678a"

  source {
    owner             = "AWS"
    source_identifier = "AURORA_MYSQL_CLUSTER_AUDIT_LOGGING"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-autoscaling-group-elb-healthcheck-required-7ceacb31" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether your Auto Scaling groups that are associated with a Classic Load Balancer are using Elastic Load Balancing health checks."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-autoscaling-group-elb-healthcheck-required-7ceacb31"

  scope {
    compliance_resource_types = ["AWS::AutoScaling::AutoScalingGroup"]
  }

  source {
    owner             = "AWS"
    source_identifier = "AUTOSCALING_GROUP_ELB_HEALTHCHECK_REQUIRED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-autoscaling-launch-config-public-ip-disabled-657f77e1" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether Amazon EC2 Auto Scaling groups have public IP addresses enabled using launch configurations."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-autoscaling-launch-config-public-ip-disabled-657f77e1"

  scope {
    compliance_resource_types = ["AWS::AutoScaling::LaunchConfiguration"]
  }

  source {
    owner             = "AWS"
    source_identifier = "AUTOSCALING_LAUNCH_CONFIG_PUBLIC_IP_DISABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-autoscaling-launch-template-238cb7a4" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether an Amazon EC2 Auto Scaling group is created from an EC2 launch template."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-autoscaling-launch-template-238cb7a4"

  scope {
    compliance_resource_types = ["AWS::AutoScaling::AutoScalingGroup"]
  }

  source {
    owner             = "AWS"
    source_identifier = "AUTOSCALING_LAUNCH_TEMPLATE"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-autoscaling-launchconfig-requires-imdsv2-ba5e08f2" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether only IMDSv2 is enabled. This control fails if the Metadata version is not included in the launch configuration or if both Metadata V1 and V2 are enabled."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-autoscaling-launchconfig-requires-imdsv2-ba5e08f2"

  scope {
    compliance_resource_types = ["AWS::AutoScaling::LaunchConfiguration"]
  }

  source {
    owner             = "AWS"
    source_identifier = "AUTOSCALING_LAUNCHCONFIG_REQUIRES_IMDSV2"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-autoscaling-multiple-az-cf43888d" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether an Auto Scaling group spans multiple Availability Zones. The control fails if an Auto Scaling group does not span multiple availability zones."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-autoscaling-multiple-az-cf43888d"

  scope {
    compliance_resource_types = ["AWS::AutoScaling::AutoScalingGroup"]
  }

  source {
    owner             = "AWS"
    source_identifier = "AUTOSCALING_MULTIPLE_AZ"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-autoscaling-multiple-instance-types-6eb2d6cb" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether an Amazon EC2 AutoScaling group uses multiple instance types. This control fails if the Amazon EC2 AutoScaling group has only one instance type defined."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-autoscaling-multiple-instance-types-6eb2d6cb"

  scope {
    compliance_resource_types = ["AWS::AutoScaling::AutoScalingGroup"]
  }

  source {
    owner             = "AWS"
    source_identifier = "AUTOSCALING_MULTIPLE_INSTANCE_TYPES"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-backup-recovery-point-encrypted-b162c300" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if a recovery point is encrypted. The rule is NON_COMPLIANT if the recovery point is not encrypted."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-backup-recovery-point-encrypted-b162c300"

  scope {
    compliance_resource_types = ["AWS::Backup::RecoveryPoint"]
  }

  source {
    owner             = "AWS"
    source_identifier = "BACKUP_RECOVERY_POINT_ENCRYPTED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-beanstalk-enhanced-health-reporting-enabled-f452cd06" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks for Elastic Beanstalk environment is configured for 'enhanced' health reporting and NON_COMPLIANT if configured for 'basic' health reporting."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-beanstalk-enhanced-health-reporting-enabled-f452cd06"

  scope {
    compliance_resource_types = ["AWS::ElasticBeanstalk::Environment"]
  }

  source {
    owner             = "AWS"
    source_identifier = "BEANSTALK_ENHANCED_HEALTH_REPORTING_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-bedrockagentcore-browsercustom-network-mode-not-public-e08bd3a5" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if an Amazon Bedrock AgentCore custom browser is configured with public network mode. The rule is NON_COMPLIANT if the NetworkMode is set to PUBLIC."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-bedrockagentcore-browsercustom-network-mode-not-public-e08bd3a5"

  scope {
    compliance_resource_types = ["AWS::BedrockAgentCore::BrowserCustom"]
  }

  source {
    owner             = "AWS"
    source_identifier = "BEDROCKAGENTCORE_BROWSERCUSTOM_NETWORK_MODE_NOT_PUBLIC"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-bedrockagentcore-browsercustom-recording-enabled-301294c3" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if an Amazon Bedrock AgentCore custom browser has session recording enabled with an S3 destination configured."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-bedrockagentcore-browsercustom-recording-enabled-301294c3"

  scope {
    compliance_resource_types = ["AWS::BedrockAgentCore::BrowserCustom"]
  }

  source {
    owner             = "AWS"
    source_identifier = "BEDROCKAGENTCORE_BROWSERCUSTOM_RECORDING_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-bedrockagentcore-gateway-authorizer-enabled-d9d96d85" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether an Amazon Bedrock AgentCore Gateway requires authentication for inbound requests. The rule is NON_COMPLIANT if the gateway has AuthorizerType set to NONE."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-bedrockagentcore-gateway-authorizer-enabled-d9d96d85"

  scope {
    compliance_resource_types = ["AWS::BedrockAgentCore::Gateway"]
  }

  source {
    owner             = "AWS"
    source_identifier = "BEDROCKAGENTCORE_GATEWAY_AUTHORIZER_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-bedrockagentcore-runtime-private-network-required-2eb5d6d0" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if an Amazon Bedrock AgentCore runtime is configured with public network access. The rule is NON_COMPLIANT if the runtime has NetworkMode set to PUBLIC."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-bedrockagentcore-runtime-private-network-required-2eb5d6d0"

  scope {
    compliance_resource_types = ["AWS::BedrockAgentCore::Runtime"]
  }

  source {
    owner             = "AWS"
    source_identifier = "BEDROCKAGENTCORE_RUNTIME_PRIVATE_NETWORK_REQUIRED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-clb-desync-mode-check-4cd55d01" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks if Classic Load Balancers (CLB) are configured with a user defined Desync mitigation mode. This control fails if CLB Desync mitigation mode does not match with user defined Desync mitigation mode."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{\"desyncMode\":\"defensive,strictest\"}"
  name             = "securityhub-clb-desync-mode-check-4cd55d01"

  scope {
    compliance_resource_types = ["AWS::ElasticLoadBalancing::LoadBalancer"]
  }

  source {
    owner             = "AWS"
    source_identifier = "CLB_DESYNC_MODE_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-clb-multiple-az-2a407ca1" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether a Classic Load Balancer has been configured to span multiple Availability Zones. The control fails if the Classic Load Balancer does not span multiple availability zones."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-clb-multiple-az-2a407ca1"

  scope {
    compliance_resource_types = ["AWS::ElasticLoadBalancing::LoadBalancer"]
  }

  source {
    owner             = "AWS"
    source_identifier = "CLB_MULTIPLE_AZ"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-cloud-trail-cloud-watch-logs-enabled-3fe96d3e" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether AWS CloudTrail trails are configured to send logs to Amazon CloudWatch logs."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-cloud-trail-cloud-watch-logs-enabled-3fe96d3e"

  source {
    owner             = "AWS"
    source_identifier = "CLOUD_TRAIL_CLOUD_WATCH_LOGS_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-cloud-trail-encryption-enabled-ff2a4d67" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Ensure CloudTrail logs are encrypted at rest using KMS CMKs"

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-cloud-trail-encryption-enabled-ff2a4d67"

  source {
    owner             = "AWS"
    source_identifier = "CLOUD_TRAIL_ENCRYPTION_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-cloud-trail-log-file-validation-enabled-202f8ac4" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether AWS CloudTrail creates a signed digest file with logs."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-cloud-trail-log-file-validation-enabled-202f8ac4"

  source {
    owner             = "AWS"
    source_identifier = "CLOUD_TRAIL_LOG_FILE_VALIDATION_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-cloudformation-stack-service-role-check-a14d9046" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if AWS CloudFormation stacks are associated with service roles. The rule is NON_COMPLIANT if a CloudFormation stack does not have a service role associated with it."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-cloudformation-stack-service-role-check-a14d9046"

  scope {
    compliance_resource_types = ["AWS::CloudFormation::Stack"]
  }

  source {
    owner             = "AWS"
    source_identifier = "CLOUDFORMATION_STACK_SERVICE_ROLE_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-cloudformation-termination-protection-check-67806976" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if AWS CloudFormation Stack has Termination Protection enabled. This rule is NON_COMPLIANT if AWS CloudFormation Stack does not have Termination Protection enabled."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-cloudformation-termination-protection-check-67806976"

  scope {
    compliance_resource_types = ["AWS::CloudFormation::Stack"]
  }

  source {
    owner             = "AWS"
    source_identifier = "CLOUDFORMATION_TERMINATION_PROTECTION_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-cmk-backing-key-rotation-enabled-a7845999" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks that key rotation is enabled for customer created customer master key (CMK)"

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-cmk-backing-key-rotation-enabled-a7845999"

  source {
    owner             = "AWS"
    source_identifier = "CMK_BACKING_KEY_ROTATION_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-codebuild-project-envvar-awscred-check-5987d707" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether the project contains environment variables AWS_ACCESS_KEY_ID and AWS_SECRET_ACCESS_KEY."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-codebuild-project-envvar-awscred-check-5987d707"

  scope {
    compliance_resource_types = ["AWS::CodeBuild::Project"]
  }

  source {
    owner             = "AWS"
    source_identifier = "CODEBUILD_PROJECT_ENVVAR_AWSCRED_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-codebuild-project-logging-enabled-e8f643bb" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether a CodeBuild project environment has at least one log option enabled. This control fails if s3 or CloudWatch logs aren't present or in DISABLED status. The control passes if the status of either logs is ENABLED."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-codebuild-project-logging-enabled-e8f643bb"

  scope {
    compliance_resource_types = ["AWS::CodeBuild::Project"]
  }

  source {
    owner             = "AWS"
    source_identifier = "CODEBUILD_PROJECT_LOGGING_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-codebuild-project-s3-logs-encrypted-a7d2ef21" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if a AWS CodeBuild project configured with Amazon S3 Logs has encryption enabled for its logs. The rule is NON_COMPLIANT if `encryptionDisabled` is set to `true` in a S3LogsConfig of a CodeBuild project. "

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-codebuild-project-s3-logs-encrypted-a7d2ef21"

  scope {
    compliance_resource_types = ["AWS::CodeBuild::Project"]
  }

  source {
    owner             = "AWS"
    source_identifier = "CODEBUILD_PROJECT_S3_LOGS_ENCRYPTED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-codebuild-project-source-repo-url-check-d5b392b9" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether the GitHub or Bitbucket source repository URL contains either personal access tokens or user name and password."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-codebuild-project-source-repo-url-check-d5b392b9"

  scope {
    compliance_resource_types = ["AWS::CodeBuild::Project"]
  }

  source {
    owner             = "AWS"
    source_identifier = "CODEBUILD_PROJECT_SOURCE_REPO_URL_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-codebuild-report-group-encrypted-at-rest-5351a01d" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if CodeBuild ReportGroup is encrypted at rest, The rule is NON_COMPLIANT if CodeBuild ReportGroup is not encrypted at rest"

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-codebuild-report-group-encrypted-at-rest-5351a01d"

  scope {
    compliance_resource_types = ["AWS::CodeBuild::ReportGroup"]
  }

  source {
    owner             = "AWS"
    source_identifier = "CODEBUILD_REPORT_GROUP_ENCRYPTED_AT_REST"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-cognito-identity-pool-unauth-access-check-16be56b0" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if Amazon Cognito Identity Pool allows unauthenticated identities. The rule is NON_COMPLIANT if the Identity Pool is configured to allow unauthenticated identities."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-cognito-identity-pool-unauth-access-check-16be56b0"

  scope {
    compliance_resource_types = ["AWS::Cognito::IdentityPool"]
  }

  source {
    owner             = "AWS"
    source_identifier = "COGNITO_IDENTITY_POOL_UNAUTH_ACCESS_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-cognito-user-pool-advanced-security-enabled-ad17b5c7" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if an Amazon Cognito user pool has Advanced security enabled. This rule is NON_COMPLIANT if Advanced security is not enabled."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{\"SecurityMode\":\"ENFORCED\"}"
  name             = "securityhub-cognito-user-pool-advanced-security-enabled-ad17b5c7"

  scope {
    compliance_resource_types = ["AWS::Cognito::UserPool"]
  }

  source {
    owner             = "AWS"
    source_identifier = "COGNITO_USER_POOL_ADVANCED_SECURITY_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-cognito-user-pool-deletion-protection-enabled-603d9525" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether Amazon Cognito user pools deletion protection enabled.This rule is NON_COMPLIANT if a user pool has deletion protection disabled."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-cognito-user-pool-deletion-protection-enabled-603d9525"

  scope {
    compliance_resource_types = ["AWS::Cognito::UserPool"]
  }

  source {
    owner             = "AWS"
    source_identifier = "COGNITO_USER_POOL_DELETION_PROTECTION_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-cognito-user-pool-mfa-enabled-7a752caa" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether Cognito user pool configured with PASSWORD only sign in policy has MFA enabled. This rule is NON_COMPLIANT if the Cognito user pool configured with PASSWORD only sign in policy does not have MFA enabled."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-cognito-user-pool-mfa-enabled-7a752caa"

  scope {
    compliance_resource_types = ["AWS::Cognito::UserPool"]
  }

  source {
    owner             = "AWS"
    source_identifier = "COGNITO_USER_POOL_MFA_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-cognito-user-pool-password-policy-check-567336d9" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if the password policy for Amazon cognito user pool meets the specified requirements indicated in the parameters. The rule is NON_COMPLIANT if the user pool password policy does not meet the specified requirements."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{\"requireSymbols\":\"True\",\"temporaryPasswordValidity\":\"7\",\"minLength\":\"8\",\"requireNumbers\":\"True\",\"requireUppercase\":\"True\",\"requireLowercase\":\"True\"}"
  name             = "securityhub-cognito-user-pool-password-policy-check-567336d9"

  scope {
    compliance_resource_types = ["AWS::Cognito::UserPool"]
  }

  source {
    owner             = "AWS"
    source_identifier = "COGNITO_USER_POOL_PASSWORD_POLICY_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-cognito-userpool-cust-auth-threat-full-check-48f88b93" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if Amazon Cognito user pools have threat protection enabled with full-function enforcement mode for custom authentication. This rule is NON_COMPLIANT if threat protection for custom authentication is not set to full-function enforcement mode."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-cognito-userpool-cust-auth-threat-full-check-48f88b93"

  scope {
    compliance_resource_types = ["AWS::Cognito::UserPool"]
  }

  source {
    owner             = "AWS"
    source_identifier = "COGNITO_USERPOOL_CUST_AUTH_THREAT_FULL_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-custom-eventbus-policy-attached-2dba8bf1" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if Amazon EventBridge custom event buses have a resource-based policy attached. The rule is NON_COMPLIANT if a custom event bus policy does not have an attached resource-based policy."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-custom-eventbus-policy-attached-2dba8bf1"

  scope {
    compliance_resource_types = ["AWS::Events::EventBus"]
  }

  source {
    owner             = "AWS"
    source_identifier = "CUSTOM_EVENTBUS_POLICY_ATTACHED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-datasync-task-logging-enabled-1963a7ad" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if DataSync Task has logging enabled. The rule is NON_COMPLIANT if DataSync Task does not have logging enabled."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-datasync-task-logging-enabled-1963a7ad"

  scope {
    compliance_resource_types = ["AWS::DataSync::Task"]
  }

  source {
    owner             = "AWS"
    source_identifier = "DATASYNC_TASK_LOGGING_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-dax-encryption-enabled-854066b7" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks that DynamoDB Accelerator (DAX) clusters are encrypted. The rule is NON_COMPLIANT if a DAX cluster is not encrypted."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "TwentyFour_Hours"
  name                        = "securityhub-dax-encryption-enabled-854066b7"

  source {
    owner             = "AWS"
    source_identifier = "DAX_ENCRYPTION_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-dax-tls-endpoint-encryption-0ca60f3e" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if your Amazon DynamoDB Accelerator (DAX) cluster has ClusterEndpointEncryptionType set to TLS. The rule is NON_COMPLIANT if a DAX cluster is not encrypted by transport layer security (TLS)."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-dax-tls-endpoint-encryption-0ca60f3e"

  source {
    owner             = "AWS"
    source_identifier = "DAX_TLS_ENDPOINT_ENCRYPTION"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-db-instance-backup-enabled-29d1e21b" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether RDS DB instances have backups enabled. Optionally, the rule checks the backup retention period and the backup window."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{\"backupRetentionMinimum\":\"7\",\"checkReadReplicas\":\"False\"}"
  name             = "securityhub-db-instance-backup-enabled-29d1e21b"

  scope {
    compliance_resource_types = ["AWS::RDS::DBInstance"]
  }

  source {
    owner             = "AWS"
    source_identifier = "DB_INSTANCE_BACKUP_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-dms-auto-minor-version-upgrade-check-b6d58051" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if an AWS Database Migration Service (AWS DMS) replication instance has automatic minor version upgrades enabled. The rule is NON_COMPLIANT if an AWS DMS replication instance is not configured with automatic minor version upgrades."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-dms-auto-minor-version-upgrade-check-b6d58051"

  scope {
    compliance_resource_types = ["AWS::DMS::ReplicationInstance"]
  }

  source {
    owner             = "AWS"
    source_identifier = "DMS_AUTO_MINOR_VERSION_UPGRADE_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-dms-endpoint-ssl-configured-53700fee" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if AWS Database Migration Service (AWS DMS) endpoints are configured with an SSL connection. The rule is NON_COMPLIANT if AWS DMS does not have an SSL connection configured."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-dms-endpoint-ssl-configured-53700fee"

  scope {
    compliance_resource_types = ["AWS::DMS::Endpoint"]
  }

  source {
    owner             = "AWS"
    source_identifier = "DMS_ENDPOINT_SSL_CONFIGURED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-dms-mongo-db-authentication-enabled-badaecee" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if AWS Database Migration Service (AWS DMS) endpoints for MongoDb data stores are enabled for password-based authentication and access control. The rule is NON_COMPLIANT if password-based authentication and access control is not enabled."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-dms-mongo-db-authentication-enabled-badaecee"

  scope {
    compliance_resource_types = ["AWS::DMS::Endpoint"]
  }

  source {
    owner             = "AWS"
    source_identifier = "DMS_MONGO_DB_AUTHENTICATION_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-dms-neptune-iam-authorization-enabled-85a2176a" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if an AWS Database Migration Service (AWS DMS) endpoint for Amazon Neptune databases is configured with IAM authorization. The rule is NON_COMPLIANT if an AWS DMS endpoint where Neptune is the target has IamAuthEnabled set to false."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-dms-neptune-iam-authorization-enabled-85a2176a"

  scope {
    compliance_resource_types = ["AWS::DMS::Endpoint"]
  }

  source {
    owner             = "AWS"
    source_identifier = "DMS_NEPTUNE_IAM_AUTHORIZATION_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-dms-redis-tls-enabled-9f617119" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if AWS Database Migration Service (AWS DMS) endpoints for Redis data stores are enabled for TLS/SSL encryption of data communicated with other endpoints. The rule is NON_COMPLIANT if TLS/SSL encryption is not enabled."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-dms-redis-tls-enabled-9f617119"

  scope {
    compliance_resource_types = ["AWS::DMS::Endpoint"]
  }

  source {
    owner             = "AWS"
    source_identifier = "DMS_REDIS_TLS_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-dms-replication-instance-multi-az-enabled-cb3759cb" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if AWS Database Migration Service (DMS) replication instances are configured with multiple Availability Zones. The rule is NON_COMPLIANT if a DMS replication instance is not configured to use multiple Availability Zones."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-dms-replication-instance-multi-az-enabled-cb3759cb"

  scope {
    compliance_resource_types = ["AWS::DMS::ReplicationInstance"]
  }

  source {
    owner             = "AWS"
    source_identifier = "DMS_REPLICATION_INSTANCE_MULTI_AZ_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-dms-replication-not-public-e7f15c40" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether AWS Database Migration Service replication instances are public. The rule is NON_COMPLIANT if PubliclyAccessible field is true."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-dms-replication-not-public-e7f15c40"

  source {
    owner             = "AWS"
    source_identifier = "DMS_REPLICATION_NOT_PUBLIC"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-dms-replication-task-sourcedb-logging-24aad73e" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if logging is enabled with a valid severity level for AWS DMS replication tasks of a source database. The rule is NON_COMPLIANT if logging is not enabled or logs for DMS replication tasks of a source database have a severity level that invalid."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-dms-replication-task-sourcedb-logging-24aad73e"

  scope {
    compliance_resource_types = ["AWS::DMS::ReplicationTask"]
  }

  source {
    owner             = "AWS"
    source_identifier = "DMS_REPLICATION_TASK_SOURCEDB_LOGGING"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-dms-replication-task-targetdb-logging-85be294c" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if logging is enabled with a valid severity level for AWS DMS replication task events of a target database. The rule is NON_COMPLIANT if logging is not enabled or replication task logging of a target database has a severity level that is invalid."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-dms-replication-task-targetdb-logging-85be294c"

  scope {
    compliance_resource_types = ["AWS::DMS::ReplicationTask"]
  }

  source {
    owner             = "AWS"
    source_identifier = "DMS_REPLICATION_TASK_TARGETDB_LOGGING"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-docdb-cluster-audit-logging-enabled-145f5b57" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if an Amazon DocumentDB (with MongoDB compatibility) instance cluster has CloudWatch log export enabled for audit logs. The rule is NON_COMPLIANT if an Amazon DocumentDB instance cluster does not have CloudWatch log export enabled for audit logs."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-docdb-cluster-audit-logging-enabled-145f5b57"

  scope {
    compliance_resource_types = ["AWS::RDS::DBCluster"]
  }

  source {
    owner             = "AWS"
    source_identifier = "DOCDB_CLUSTER_AUDIT_LOGGING_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-docdb-cluster-backup-retention-check-947e17c0" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if an Amazon Document DB cluster retention period is set to a specific number of days. The rule is NON_COMPLIANT if the retention period is less than the value specified by the parameter."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-docdb-cluster-backup-retention-check-947e17c0"

  scope {
    compliance_resource_types = ["AWS::RDS::DBCluster"]
  }

  source {
    owner             = "AWS"
    source_identifier = "DOCDB_CLUSTER_BACKUP_RETENTION_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-docdb-cluster-deletion-protection-enabled-bd328b03" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if an Amazon DocumentDB (with MongoDB compatibility) cluster has deletion protection enabled. The rule is NON_COMPLIANT if an Amazon DocumentDB cluster has the deletionProtection field set to false."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-docdb-cluster-deletion-protection-enabled-bd328b03"

  scope {
    compliance_resource_types = ["AWS::RDS::DBCluster"]
  }

  source {
    owner             = "AWS"
    source_identifier = "DOCDB_CLUSTER_DELETION_PROTECTION_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-docdb-cluster-encrypted-1dc00daa" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if storage encryption is enabled for your Amazon DocumentDB DB clusters. The rule is NON_COMPLIANT if storage encryption is not enabled."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-docdb-cluster-encrypted-1dc00daa"

  scope {
    compliance_resource_types = ["AWS::RDS::DBCluster"]
  }

  source {
    owner             = "AWS"
    source_identifier = "DOCDB_CLUSTER_ENCRYPTED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-docdb-cluster-encrypted-in-transit-0a4de503" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if connections to Amazon DocumentDB clusters are configured to use encryption in transit. The rule is NON_COMPLIANT if the parameter group is not \"in-sync\", or the TLS parameter is set to either \"disabled\" or a value in excludeTlsParameters."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{\"excludeTlsParameters\":\"enabled, disabled\"}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-docdb-cluster-encrypted-in-transit-0a4de503"

  source {
    owner             = "AWS"
    source_identifier = "DOCDB_CLUSTER_ENCRYPTED_IN_TRANSIT"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-docdb-cluster-snapshot-public-prohibited-59608040" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if Amazon DocumentDB manual cluster snapshots are public. The rule is NON_COMPLIANT if any Amazon DocumentDB manual cluster snapshots are public."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-docdb-cluster-snapshot-public-prohibited-59608040"

  scope {
    compliance_resource_types = ["AWS::RDS::DBClusterSnapshot"]
  }

  source {
    owner             = "AWS"
    source_identifier = "DOCDB_CLUSTER_SNAPSHOT_PUBLIC_PROHIBITED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-dynamodb-autoscaling-enabled-1b776609" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether Auto Scaling or On-Demand is enabled on your DynamoDB tables and/or global secondary indexes. Optionally you can set the read and write capacity units for the table or global secondary index."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-dynamodb-autoscaling-enabled-1b776609"

  source {
    owner             = "AWS"
    source_identifier = "DYNAMODB_AUTOSCALING_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-dynamodb-pitr-enabled-4729afe0" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks that point in time recovery (PITR) is enabled for Amazon DynamoDB tables. The rule is NON_COMPLIANT if point in time recovery is not enabled for Amazon DynamoDB tables"

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-dynamodb-pitr-enabled-4729afe0"

  scope {
    compliance_resource_types = ["AWS::DynamoDB::Table"]
  }

  source {
    owner             = "AWS"
    source_identifier = "DYNAMODB_PITR_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-dynamodb-table-deletion-protection-enabled-7111d3dc" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if an Amazon DynamoDB table have deletion protection set to enabled. The rule is NON_COMPLIANT if the table have deletion protection set to disabled."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-dynamodb-table-deletion-protection-enabled-7111d3dc"

  scope {
    compliance_resource_types = ["AWS::DynamoDB::Table"]
  }

  source {
    owner             = "AWS"
    source_identifier = "DYNAMODB_TABLE_DELETION_PROTECTION_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-ebs-snapshot-block-public-access-f1bf3eff" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if the public access is blocked for Amazon EBS snapshots in an AWS Region. The rule is NON_COMPLIANT if public access for EBS snapshots in an AWS Region is not blocked."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-ebs-snapshot-block-public-access-f1bf3eff"

  scope {
    compliance_resource_types = ["AWS::EC2::SnapshotBlockPublicAccess"]
  }

  source {
    owner             = "AWS"
    source_identifier = "EBS_SNAPSHOT_BLOCK_PUBLIC_ACCESS"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-ebs-snapshot-public-restorable-check-6b714728" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether Amazon Elastic Block Store snapshots are not publicly restorable."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-ebs-snapshot-public-restorable-check-6b714728"

  source {
    owner             = "AWS"
    source_identifier = "EBS_SNAPSHOT_PUBLIC_RESTORABLE_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-ec2-client-vpn-connection-log-enabled-7e9be0a9" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if AWS Client VPN endpoint has client connection logging enabled. The rule is NON_COMPLIANT if 'Configuration.ConnectionLogOptions.Enabled' is set to false."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-ec2-client-vpn-connection-log-enabled-7e9be0a9"

  scope {
    compliance_resource_types = ["AWS::EC2::ClientVpnEndpoint"]
  }

  source {
    owner             = "AWS"
    source_identifier = "EC2_CLIENT_VPN_CONNECTION_LOG_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-ec2-ebs-encryption-by-default-122fffe6" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks that Amazon Elastic Block Store (EBS) encryption is enabled by default. The rule is NON_COMPLIANT if the encryption is not enabled."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-ec2-ebs-encryption-by-default-122fffe6"

  source {
    owner             = "AWS"
    source_identifier = "EC2_EBS_ENCRYPTION_BY_DEFAULT"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-ec2-enis-source-destination-check-enabled-1643b687" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if EC2 ENIs managed by users have source/destination check enabled. The rule is NON_COMPLIANT if source/destination check is disabled on these ENIs for 'lambda', 'aws_codestar_connections_managed', 'branch', 'efa', 'interface', and 'quicksight'."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-ec2-enis-source-destination-check-enabled-1643b687"

  scope {
    compliance_resource_types = ["AWS::EC2::NetworkInterface"]
  }

  source {
    owner             = "AWS"
    source_identifier = "EC2_ENIS_SOURCE_DESTINATION_CHECK_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-ec2-imdsv2-check-7723511a" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether your Amazon Elastic Compute Cloud (Amazon EC2) instance metadata version is configured with Instance Metadata Service Version 2 (IMDSv2)."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-ec2-imdsv2-check-7723511a"

  scope {
    compliance_resource_types = ["AWS::EC2::Instance"]
  }

  source {
    owner             = "AWS"
    source_identifier = "EC2_IMDSV2_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-ec2-instance-managed-by-ssm-63dac6b5" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether the Amazon EC2 instances in your account are managed by AWS Systems Manager."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-ec2-instance-managed-by-ssm-63dac6b5"

  scope {
    compliance_resource_types = ["AWS::EC2::Instance", "AWS::SSM::ManagedInstanceInventory"]
  }

  source {
    owner             = "AWS"
    source_identifier = "EC2_INSTANCE_MANAGED_BY_SSM"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-ec2-instance-multiple-eni-check-bc9793d7" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks to see if Amazon EC2 instance uses multiple ENI/EFA. This control will pass if single network adapters is used."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-ec2-instance-multiple-eni-check-bc9793d7"

  scope {
    compliance_resource_types = ["AWS::EC2::Instance"]
  }

  source {
    owner             = "AWS"
    source_identifier = "EC2_INSTANCE_MULTIPLE_ENI_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-ec2-instance-no-public-ip-844c11b9" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether Amazon Elastic Compute Cloud (Amazon EC2) instances have a public IP association. The rule is NON_COMPLIANT if the publicIp field is present in the Amazon EC2 instance configuration item. This rule applies only to IPv4."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-ec2-instance-no-public-ip-844c11b9"

  scope {
    compliance_resource_types = ["AWS::EC2::Instance"]
  }

  source {
    owner             = "AWS"
    source_identifier = "EC2_INSTANCE_NO_PUBLIC_IP"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-ec2-launch-template-imdsv2-check-ce6e88b3" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if the currently set default version of an Amazon EC2 Launch Template requires new launched instances to use V2 of the Amazon EC2 Instance Metadata Service (IMDSv2). The rule is NON_COMPLIANT if 'Metadata version' is not specified as V2 (IMDSv2)."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-ec2-launch-template-imdsv2-check-ce6e88b3"

  scope {
    compliance_resource_types = ["AWS::EC2::LaunchTemplate"]
  }

  source {
    owner             = "AWS"
    source_identifier = "EC2_LAUNCH_TEMPLATE_IMDSV2_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-ec2-launch-template-public-ip-disabled-7fd1ace5" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if Amazon EC2 Launch Templates are set to assign public IP addresses to Network Interfaces. The rule is NON_COMPLIANT if the default version of an EC2 Launch Template has at least 1 Network Interface with  'AssociatePublicIpAddress' set to 'true'."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-ec2-launch-template-public-ip-disabled-7fd1ace5"

  scope {
    compliance_resource_types = ["AWS::EC2::LaunchTemplate"]
  }

  source {
    owner             = "AWS"
    source_identifier = "EC2_LAUNCH_TEMPLATE_PUBLIC_IP_DISABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-ec2-launch-templates-ebs-volume-encrypted-06945089" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether Amazon EC2 launch templates have encryption enabled for all attached EBS volumes.The rule is NON_COMPLIANT if encryption is set to False for any EBS volume configured in the launch template."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-ec2-launch-templates-ebs-volume-encrypted-06945089"

  scope {
    compliance_resource_types = ["AWS::EC2::LaunchTemplate"]
  }

  source {
    owner             = "AWS"
    source_identifier = "EC2_LAUNCH_TEMPLATES_EBS_VOLUME_ENCRYPTED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-ec2-managedinstance-association-compliance-status-check-3fcba49a" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether the compliance status of the Amazon EC2 Systems Manager association compliance is COMPLIANT or NON_COMPLIANT after the association execution on the instance. The rule is COMPLIANT if the field status is COMPLIANT."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-ec2-managedinstance-association-compliance-status-check-3fcba49a"

  scope {
    compliance_resource_types = ["AWS::SSM::AssociationCompliance"]
  }

  source {
    owner             = "AWS"
    source_identifier = "EC2_MANAGEDINSTANCE_ASSOCIATION_COMPLIANCE_STATUS_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-ec2-managedinstance-patch-compliance-a35c5d76" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether the compliance status of the Amazon EC2 Systems Manager patch compliance is COMPLIANT or NON_COMPLIANT after the patch installation on the instance."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-ec2-managedinstance-patch-compliance-a35c5d76"

  scope {
    compliance_resource_types = ["AWS::SSM::PatchCompliance"]
  }

  source {
    owner             = "AWS"
    source_identifier = "EC2_MANAGEDINSTANCE_PATCH_COMPLIANCE_STATUS_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-ec2-stopped-instance-days-check-3b69eef8" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if there are EC2 instances stopped for more than the specified allowed days. The rule is NON_COMPLIANT if any instance has been stopped longer than the allowed days."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{\"AllowedDays\":\"30\"}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-ec2-stopped-instance-days-check-3b69eef8"

  source {
    owner             = "AWS"
    source_identifier = "EC2_STOPPED_INSTANCE_DAYS_CHECK_PVT"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-ec2-transit-gateway-auto-vpc-attach-disabled-1fd4a759" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks if EC2 Transit Gateways are automatically accepting shared VPC attachments requests. This control will fail for a Transit Gateway that automatically accept shared VPC attachment requests."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-ec2-transit-gateway-auto-vpc-attach-disabled-1fd4a759"

  scope {
    compliance_resource_types = ["AWS::EC2::TransitGateway"]
  }

  source {
    owner             = "AWS"
    source_identifier = "EC2_TRANSIT_GATEWAY_AUTO_VPC_ATTACH_DISABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-ec2-vpc-bpa-internet-gateway-blocked-43dcc86a" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if the EC2 VPC BPA options mode for Amazon VPCs is configured to block internet traffic. The rule is NON_COMPLIANT if the EC2 VPC BPA options mode is not configured to block traffic. Optionally, the rule can check the direction traffic is blocked."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-ec2-vpc-bpa-internet-gateway-blocked-43dcc86a"

  scope {
    compliance_resource_types = ["AWS::EC2::VPCBlockPublicAccessOptions"]
  }

  source {
    owner = "CUSTOM_LAMBDA"

    source_detail {
      event_source = "aws.config"
      message_type = "ConfigurationItemChangeNotification"
    }

    source_detail {
      event_source = "aws.config"
      message_type = "OversizedConfigurationItemChangeNotification"
    }

    source_identifier = "arn:aws:lambda:us-east-2:464133133330:function:SecurityHubConfigRule"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-ec2-vpn-connection-ike-version-check-06012646" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if an Amazon EC2 VPN connection is configured to use only IKEv2 protocol. The rule is NON_COMPLIANT if the VPN connection's tunnel allows IKE versions other than IKEv2."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-ec2-vpn-connection-ike-version-check-06012646"

  scope {
    compliance_resource_types = ["AWS::EC2::VPNConnection"]
  }

  source {
    owner             = "AWS"
    source_identifier = "EC2_VPN_CONNECTION_IKE_VERSION_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-ec2-vpn-connection-logging-enabled-418184a5" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if AWS Site-to-Site VPN connections have Amazon CloudWatch logging enabled for both tunnels. The rule is NON_COMPLIANT if a Site-to-Site VPN connection does not have CloudWatch logging enabled for either or both tunnels."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-ec2-vpn-connection-logging-enabled-418184a5"

  scope {
    compliance_resource_types = ["AWS::EC2::VPNConnection"]
  }

  source {
    owner             = "AWS"
    source_identifier = "EC2_VPN_CONNECTION_LOGGING_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-ecr-private-image-scanning-enabled-397009ba" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether a private ECR repository has image scanning enabled. This control fails if a private ECR repository has image scanning disabled."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-ecr-private-image-scanning-enabled-397009ba"

  source {
    owner             = "AWS"
    source_identifier = "ECR_PRIVATE_IMAGE_SCANNING_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-ecr-private-lifecycle-policy-configured-30783076" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether a ECR repository has at least one lifecycle policy configured. This control fails if a ECR repository does not have any lifecycle policies configured."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-ecr-private-lifecycle-policy-configured-30783076"

  scope {
    compliance_resource_types = ["AWS::ECR::Repository"]
  }

  source {
    owner             = "AWS"
    source_identifier = "ECR_PRIVATE_LIFECYCLE_POLICY_CONFIGURED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-ecr-private-tag-immutability-enabled-c0cef4ab" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether a private ECR repository has tag immutability enabled. This control fails if a private ECR repository has tag immutability disabled."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-ecr-private-tag-immutability-enabled-c0cef4ab"

  scope {
    compliance_resource_types = ["AWS::ECR::Repository"]
  }

  source {
    owner             = "AWS"
    source_identifier = "ECR_PRIVATE_TAG_IMMUTABILITY_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-ecs-capacity-provider-termination-check-41862c27" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if an Amazon ECS Capacity provider has managed termination protection enabled. This rule is NON_COMPLIANT if managed termination protection is disabled on the ECS Capacity Provider."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-ecs-capacity-provider-termination-check-41862c27"

  scope {
    compliance_resource_types = ["AWS::ECS::CapacityProvider"]
  }

  source {
    owner             = "AWS"
    source_identifier = "ECS_CAPACITY_PROVIDER_TERMINATION_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-ecs-container-insights-enabled-942149f1" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks if ECS clusters have container insights enabled. This control fails if container insights are disabled."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-ecs-container-insights-enabled-942149f1"

  scope {
    compliance_resource_types = ["AWS::ECS::Cluster"]
  }

  source {
    owner             = "AWS"
    source_identifier = "ECS_CONTAINER_INSIGHTS_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-ecs-containers-nonprivileged-3664b127" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks if the Privileged parameter in the container definition of Amazon ECS Task Definitions is set to 'true'. This control fails if the Privileged parameter is 'true'."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-ecs-containers-nonprivileged-3664b127"

  scope {
    compliance_resource_types = ["AWS::ECS::TaskDefinition"]
  }

  source {
    owner             = "AWS"
    source_identifier = "ECS_CONTAINERS_NONPRIVILEGED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-ecs-containers-readonly-access-2c974569" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks if ECS Containers are limited to read-only access to its mounted root filesystems. This control fails if the readonlyRootFilesystem parameter in the container definition of ECSTaskDefinitions is set to 'false'."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-ecs-containers-readonly-access-2c974569"

  scope {
    compliance_resource_types = ["AWS::ECS::TaskDefinition"]
  }

  source {
    owner             = "AWS"
    source_identifier = "ECS_CONTAINERS_READONLY_ACCESS"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-ecs-fargate-latest-platform-version-9bc5932f" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks if ECS Fargate Services is running on the latest Fargate platform version. This control fails if \"PlatformVersion\" is not set to \"LATEST\" "

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{\"latestLinuxVersion\":\"1.4.0\",\"latestWindowsVersion\":\"1.0.0\"}"
  name             = "securityhub-ecs-fargate-latest-platform-version-9bc5932f"

  scope {
    compliance_resource_types = ["AWS::ECS::Service"]
  }

  source {
    owner             = "AWS"
    source_identifier = "ECS_FARGATE_LATEST_PLATFORM_VERSION"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-ecs-no-environment-secrets-28b69e1e" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks if the key value of any variables in the 'environment' parameter of container definitions includes AWS_ACCESS_KEY_ID, AWS_SECRET_ACCESS_KEY, or ECS_ENGINE_AUTH_DATA."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{\"secretKeys\":\"AWS_ACCESS_KEY_ID,AWS_SECRET_ACCESS_KEY,ECS_ENGINE_AUTH_DATA\"}"
  name             = "securityhub-ecs-no-environment-secrets-28b69e1e"

  scope {
    compliance_resource_types = ["AWS::ECS::TaskDefinition"]
  }

  source {
    owner             = "AWS"
    source_identifier = "ECS_NO_ENVIRONMENT_SECRETS"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-ecs-service-assign-public-ip-disabled-fb936ecb" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether ECS services are configured to automatically assign public IP addresses. This control fails if AssignPublicIP is ENABLED."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{\"version\":\"1.1\"}"
  name             = "securityhub-ecs-service-assign-public-ip-disabled-fb936ecb"

  scope {
    compliance_resource_types = ["AWS::ECS::Service"]
  }

  source {
    owner = "CUSTOM_LAMBDA"

    source_detail {
      event_source = "aws.config"
      message_type = "ConfigurationItemChangeNotification"
    }

    source_detail {
      event_source = "aws.config"
      message_type = "OversizedConfigurationItemChangeNotification"
    }

    source_identifier = "arn:aws:lambda:us-east-2:464133133330:function:SecurityHubConfigRule"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-ecs-task-definition-efs-encryption-enabled-5690ffbf" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if Amazon ECS Task Definitions with EFS volumes have in-transit encryption enabled. The rule is NON_COMPLIANT if an ECS Task Definition contains an EFS volume without transit encryption enabled."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-ecs-task-definition-efs-encryption-enabled-5690ffbf"

  scope {
    compliance_resource_types = ["AWS::ECS::TaskDefinition"]
  }

  source {
    owner             = "AWS"
    source_identifier = "ECS_TASK_DEFINITION_EFS_ENCRYPTION_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-ecs-task-definition-linux-user-non-root-f843896e" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if the latest active revision of an Amazon ECS task definition configures Linux containers to run as non-root users.The rule is NON_COMPLIANT if root user is specified or user configuration is absent for any container."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-ecs-task-definition-linux-user-non-root-f843896e"

  scope {
    compliance_resource_types = ["AWS::ECS::TaskDefinition"]
  }

  source {
    owner             = "AWS"
    source_identifier = "ECS_TASK_DEFINITION_LINUX_USER_NON_ROOT"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-ecs-task-definition-log-configuration-d2c90584" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks if active Amazon ECS task definitions have a logging configuration specified."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-ecs-task-definition-log-configuration-d2c90584"

  scope {
    compliance_resource_types = ["AWS::ECS::TaskDefinition"]
  }

  source {
    owner             = "AWS"
    source_identifier = "ECS_TASK_DEFINITION_LOG_CONFIGURATION"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-ecs-task-definition-pid-mode-check-063c3dbc" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks if Amazon ECS Task Definitions are configured to share a host's process namespace with its containers. This control fails if the pidMode parameter is set to 'host'."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-ecs-task-definition-pid-mode-check-063c3dbc"

  scope {
    compliance_resource_types = ["AWS::ECS::TaskDefinition"]
  }

  source {
    owner             = "AWS"
    source_identifier = "ECS_TASK_DEFINITION_PID_MODE_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-ecs-task-definition-windows-user-non-admin-cd86010c" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if the latest active revision of an Amazon ECS task definition configures Windows containers to run as non-administrator users. The rule is NON_COMPLIANT if default administrator user is specified or user configuration is absent for any container."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-ecs-task-definition-windows-user-non-admin-cd86010c"

  scope {
    compliance_resource_types = ["AWS::ECS::TaskDefinition"]
  }

  source {
    owner             = "AWS"
    source_identifier = "ECS_TASK_DEFINITION_WINDOWS_USER_NON_ADMIN"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-ecs-taskset-assign-public-ip-disabled-2a55e690" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if ECS Taskset does not allow inbound connection to the resource. The rule is NON_COMPLIANT if ECS Taskset allows inbound connection to the resource."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-ecs-taskset-assign-public-ip-disabled-2a55e690"

  scope {
    compliance_resource_types = ["AWS::ECS::TaskSet"]
  }

  source {
    owner = "CUSTOM_LAMBDA"

    source_detail {
      event_source = "aws.config"
      message_type = "ConfigurationItemChangeNotification"
    }

    source_detail {
      event_source = "aws.config"
      message_type = "OversizedConfigurationItemChangeNotification"
    }

    source_identifier = "arn:aws:lambda:us-east-2:464133133330:function:SecurityHubConfigRule"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-efs-access-point-enforce-root-directory-ebcb9ba6" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks if Amazon Elastic File System (Amazon EFS) access points are configured to enforce a root directory. This control fails if the value of 'Path' is set to '/' (default root directory of the file system)."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-efs-access-point-enforce-root-directory-ebcb9ba6"

  scope {
    compliance_resource_types = ["AWS::EFS::AccessPoint"]
  }

  source {
    owner             = "AWS"
    source_identifier = "EFS_ACCESS_POINT_ENFORCE_ROOT_DIRECTORY"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-efs-access-point-enforce-user-identity-a888600f" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks if Amazon Elastic File System (Amazon EFS) access points are configured to enforce a user identity. This control fails if 'PosixUser' is not defined or if parameters are provided and there is no match in the corresponding parameter."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-efs-access-point-enforce-user-identity-a888600f"

  scope {
    compliance_resource_types = ["AWS::EFS::AccessPoint"]
  }

  source {
    owner             = "AWS"
    source_identifier = "EFS_ACCESS_POINT_ENFORCE_USER_IDENTITY"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-efs-automatic-backups-enabled-11daecc3" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if EFS FileSystem has backup enabled, The rule is NON_COMPLIANT if EFS FileSystem does not have backup enabled"

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-efs-automatic-backups-enabled-11daecc3"

  scope {
    compliance_resource_types = ["AWS::EFS::FileSystem"]
  }

  source {
    owner             = "AWS"
    source_identifier = "EFS_AUTOMATIC_BACKUPS_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-efs-encrypted-check-388379fd" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Elastic File System should be configured to encrypt file data at-rest using AWS KMS."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-efs-encrypted-check-388379fd"

  source {
    owner             = "AWS"
    source_identifier = "EFS_ENCRYPTED_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-efs-filesystem-ct-encrypted-f858a3ee" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if Amazon Elastic File System (Amazon EFS) encrypts data with AWS Key Management Service (AWS KMS). The rule is NON_COMPLIANT if a file system is not encrypted. Optionally, you can check if a file system is not encrypted with specified KMS keys"

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-efs-filesystem-ct-encrypted-f858a3ee"

  scope {
    compliance_resource_types = ["AWS::EFS::FileSystem"]
  }

  source {
    owner             = "AWS"
    source_identifier = "EFS_FILESYSTEM_CT_ENCRYPTED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-efs-in-backup-plan-f4707be3" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether Amazon Elastic File System (Amazon EFS) file systems are added in the backup plans of AWS Backup. The rule is NON_COMPLIANT if EFS file systems are not included in the backup plans."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-efs-in-backup-plan-f4707be3"

  source {
    owner             = "AWS"
    source_identifier = "EFS_IN_BACKUP_PLAN"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-efs-mount-target-public-accessible-ffe29068" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if an Amazon Elastic File System (Amazon EFS) mount target is not associated with a public subnet. The rule is NON-COMPLIANT if the Amazon EFS mount target is associated with a public subnet."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-efs-mount-target-public-accessible-ffe29068"

  source {
    owner             = "AWS"
    source_identifier = "EFS_MOUNT_TARGET_PUBLIC_ACCESSIBLE"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-eks-cluster-log-enabled-a5008a5c" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if an Amazon Elastic Kubernetes Service (Amazon EKS) cluster is configured with logging enabled. The rule is NON_COMPLIANT if logging for Amazon EKS clusters is not enabled or if logging is not enabled with the log type mentioned."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{\"logTypes\":\"audit\"}"
  name             = "securityhub-eks-cluster-log-enabled-a5008a5c"

  scope {
    compliance_resource_types = ["AWS::EKS::Cluster"]
  }

  source {
    owner             = "AWS"
    source_identifier = "EKS_CLUSTER_LOG_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-eks-cluster-secrets-encrypted-9c9fe1fe" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if Amazon EKS clusters are configured to have Kubernetes secrets encrypted using AWS KMS. The rule is NON_COMPLIANT if an EKS cluster does not have an encryptionConfig resource or if encryptionConfig does not name secrets as a resource."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-eks-cluster-secrets-encrypted-9c9fe1fe"

  source {
    owner             = "AWS"
    source_identifier = "EKS_CLUSTER_SECRETS_ENCRYPTED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-eks-cluster-supported-version-04fb0aed" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks if an Amazon Elastic Kubernetes Service (EKS) cluster is running a supported Kubernetes version. This control fails if an EKS cluster is running an unsupported version (less than the parameter 'oldestVersionSupported')."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{\"oldestVersionSupported\":\"1.33\"}"
  name             = "securityhub-eks-cluster-supported-version-04fb0aed"

  scope {
    compliance_resource_types = ["AWS::EKS::Cluster"]
  }

  source {
    owner             = "AWS"
    source_identifier = "EKS_CLUSTER_SUPPORTED_VERSION"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-eks-endpoint-no-public-access-c8ae5d66" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether Amazon Elastic Kubernetes Service (Amazon EKS) endpoint is not publicly accessible."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-eks-endpoint-no-public-access-c8ae5d66"

  source {
    owner             = "AWS"
    source_identifier = "EKS_ENDPOINT_NO_PUBLIC_ACCESS"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-eks-nodegroup-supported-version-check-23380827" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if an Amazon Elastic Kubernetes Service (EKS) nodegroup is running the oldest supported version. This rule is NON_COMPLIANT if an EKS cluster is running an unsupported version (less than the parameter 'oldestVersionSupported')"

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{\"oldestVersionSupported\":\"1.33\"}"
  name             = "securityhub-eks-nodegroup-supported-version-check-23380827"

  scope {
    compliance_resource_types = ["AWS::EKS::Nodegroup"]
  }

  source {
    owner             = "AWS"
    source_identifier = "EKS_NODEGROUP_SUPPORTED_VERSION_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-elastic-beanstalk-logs-to-cloudwatch-9707c81b" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if AWS Elastic Beanstalk environments are configured to send logs to Amazon CloudWatch Logs. The rule is NON_COMPLIANT if the value of `StreamLogs` is false."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-elastic-beanstalk-logs-to-cloudwatch-9707c81b"

  scope {
    compliance_resource_types = ["AWS::ElasticBeanstalk::Environment"]
  }

  source {
    owner             = "AWS"
    source_identifier = "ELASTIC_BEANSTALK_LOGS_TO_CLOUDWATCH"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-elastic-beanstalk-managed-updates-enabled-bc051534" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if managed platform updates in an AWS Elastic Beanstalk environment is enabled. The rule is NON_COMPLIANT if the value for `ManagedActionsEnabled` is set to false or if a parameter is provided whose value does not match the existing configurations."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-elastic-beanstalk-managed-updates-enabled-bc051534"

  scope {
    compliance_resource_types = ["AWS::ElasticBeanstalk::Environment"]
  }

  source {
    owner             = "AWS"
    source_identifier = "ELASTIC_BEANSTALK_MANAGED_UPDATES_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-elasticache-auto-minor-version-upgrade-check-1fdbb360" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control evaluates whether auto minor version upgrades are enabled for ElastiCache for Redis cache clusters."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "TwentyFour_Hours"
  name                        = "securityhub-elasticache-auto-minor-version-upgrade-check-1fdbb360"

  source {
    owner             = "AWS"
    source_identifier = "ELASTICACHE_AUTO_MINOR_VERSION_UPGRADE_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-elasticache-redis-cluster-automatic-backup-check-fd9f153a" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control evaluates if the Amazon ElastiCache for Redis clusters have automatic backup enabled."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{\"snapshotRetentionPeriod\":\"1\"}"
  maximum_execution_frequency = "TwentyFour_Hours"
  name                        = "securityhub-elasticache-redis-cluster-automatic-backup-check-fd9f153a"

  source {
    owner             = "AWS"
    source_identifier = "ELASTICACHE_REDIS_CLUSTER_AUTOMATIC_BACKUP_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-elasticache-repl-grp-auto-failover-enabled-8f3c2992" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks if replication groups for Amazon ElastiCache for Redis have automatic failover enabled."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "TwentyFour_Hours"
  name                        = "securityhub-elasticache-repl-grp-auto-failover-enabled-8f3c2992"

  source {
    owner             = "AWS"
    source_identifier = "ELASTICACHE_REPL_GRP_AUTO_FAILOVER_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-elasticache-repl-grp-encrypted-at-rest-5da32fbc" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether ElastiCache replication groups have encryption-at-rest enabled."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "TwentyFour_Hours"
  name                        = "securityhub-elasticache-repl-grp-encrypted-at-rest-5da32fbc"

  source {
    owner             = "AWS"
    source_identifier = "ELASTICACHE_REPL_GRP_ENCRYPTED_AT_REST"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-elasticache-repl-grp-encrypted-in-transit-c4b4593c" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether ElastiCache replication groups have encryption-in-transit enabled."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "TwentyFour_Hours"
  name                        = "securityhub-elasticache-repl-grp-encrypted-in-transit-c4b4593c"

  source {
    owner             = "AWS"
    source_identifier = "ELASTICACHE_REPL_GRP_ENCRYPTED_IN_TRANSIT"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-elasticache-repl-grp-redis-auth-enabled-9e77c0f1" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks if ElastiCache replication groups have Redis AUTH enabled."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "TwentyFour_Hours"
  name                        = "securityhub-elasticache-repl-grp-redis-auth-enabled-9e77c0f1"

  source {
    owner             = "AWS"
    source_identifier = "ELASTICACHE_REPL_GRP_REDIS_AUTH_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-elasticache-subnet-group-check-8b5aa5bc" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks if ElastiCache clusters are configured with a custom subnet group."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "TwentyFour_Hours"
  name                        = "securityhub-elasticache-subnet-group-check-8b5aa5bc"

  source {
    owner             = "AWS"
    source_identifier = "ELASTICACHE_SUBNET_GROUP_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-elasticsearch-audit-logging-enabled-1bc76ca3" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether Elasticsearch domains have audit logging enabled. This control fails if an Elasticsearch domain does not have audit logging enabled."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-elasticsearch-audit-logging-enabled-1bc76ca3"

  scope {
    compliance_resource_types = ["AWS::Elasticsearch::Domain"]
  }

  source {
    owner = "CUSTOM_LAMBDA"

    source_detail {
      event_source = "aws.config"
      message_type = "ConfigurationItemChangeNotification"
    }

    source_detail {
      event_source = "aws.config"
      message_type = "OversizedConfigurationItemChangeNotification"
    }

    source_identifier = "arn:aws:lambda:us-east-2:464133133330:function:SecurityHubConfigRule"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-elasticsearch-data-node-fault-tolerance-a3cf57ce" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether Elasticsearch domains are configured with at least three data nodes and zoneAwarenessEnabled is true."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-elasticsearch-data-node-fault-tolerance-a3cf57ce"

  scope {
    compliance_resource_types = ["AWS::Elasticsearch::Domain"]
  }

  source {
    owner = "CUSTOM_LAMBDA"

    source_detail {
      event_source = "aws.config"
      message_type = "ConfigurationItemChangeNotification"
    }

    source_detail {
      event_source = "aws.config"
      message_type = "OversizedConfigurationItemChangeNotification"
    }

    source_identifier = "arn:aws:lambda:us-east-2:464133133330:function:SecurityHubConfigRule"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-elasticsearch-encrypted-at-rest-3a1396e9" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether Elasticsearch domains have encryption at rest configuration enabled."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-elasticsearch-encrypted-at-rest-3a1396e9"

  source {
    owner             = "AWS"
    source_identifier = "ELASTICSEARCH_ENCRYPTED_AT_REST"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-elasticsearch-https-required-9f025867" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether connections to an Elasticsearch domain are using the latest TLS security policy.  The check fails if the Elasticsearch domain isn't using the latest supported policy or if HTTPs isn't enabled."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-elasticsearch-https-required-9f025867"

  scope {
    compliance_resource_types = ["AWS::Elasticsearch::Domain"]
  }

  source {
    owner = "CUSTOM_LAMBDA"

    source_detail {
      event_source = "aws.config"
      message_type = "ConfigurationItemChangeNotification"
    }

    source_detail {
      event_source = "aws.config"
      message_type = "OversizedConfigurationItemChangeNotification"
    }

    source_identifier = "arn:aws:lambda:us-east-2:464133133330:function:SecurityHubConfigRule"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-elasticsearch-in-vpc-only-a985bd87" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether Elasticsearch domains are in Amazon Virtual Private Cloud (Amazon VPC)."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-elasticsearch-in-vpc-only-a985bd87"

  source {
    owner             = "AWS"
    source_identifier = "ELASTICSEARCH_IN_VPC_ONLY"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-elasticsearch-logs-to-cloudwatch-e10c6d97" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether Elasticsearch domains are configured to send error logs to CloudWatch Logs."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{\"logTypes\":\"error\"}"
  name             = "securityhub-elasticsearch-logs-to-cloudwatch-e10c6d97"

  scope {
    compliance_resource_types = ["AWS::Elasticsearch::Domain"]
  }

  source {
    owner             = "AWS"
    source_identifier = "ELASTICSEARCH_LOGS_TO_CLOUDWATCH"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-elasticsearch-node-to-node-encryption-check-8164c23e" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Check that Elasticsearch nodes are encrypted end to end. The rule is NON_COMPLIANT if the node-to-node encryption is disabled on the domain."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-elasticsearch-node-to-node-encryption-check-8164c23e"

  scope {
    compliance_resource_types = ["AWS::Elasticsearch::Domain"]
  }

  source {
    owner             = "AWS"
    source_identifier = "ELASTICSEARCH_NODE_TO_NODE_ENCRYPTION_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-elasticsearch-primary-node-fault-tolerance-ea9cf55a" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether Elasticsearch domains are configured with at least three dedicated master nodes. This control fails if dedicatedMasterEnabled is not true."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-elasticsearch-primary-node-fault-tolerance-ea9cf55a"

  scope {
    compliance_resource_types = ["AWS::Elasticsearch::Domain"]
  }

  source {
    owner = "CUSTOM_LAMBDA"

    source_detail {
      event_source = "aws.config"
      message_type = "ConfigurationItemChangeNotification"
    }

    source_detail {
      event_source = "aws.config"
      message_type = "OversizedConfigurationItemChangeNotification"
    }

    source_identifier = "arn:aws:lambda:us-east-2:464133133330:function:SecurityHubConfigRule"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-elb-acm-certificate-required-cc9c12b4" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether a Classic Load Balancer uses HTTPS/SSL certificates provided by AWS Certificate Manager."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-elb-acm-certificate-required-cc9c12b4"

  scope {
    compliance_resource_types = ["AWS::ElasticLoadBalancing::LoadBalancer"]
  }

  source {
    owner             = "AWS"
    source_identifier = "ELB_ACM_CERTIFICATE_REQUIRED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-elb-connection-draining-enabled-86997e3f" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether AWS Classic Load Balancers have connection draining enabled."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-elb-connection-draining-enabled-86997e3f"

  scope {
    compliance_resource_types = ["AWS::ElasticLoadBalancing::LoadBalancer"]
  }

  source {
    owner = "CUSTOM_LAMBDA"

    source_detail {
      event_source = "aws.config"
      message_type = "ConfigurationItemChangeNotification"
    }

    source_detail {
      event_source = "aws.config"
      message_type = "OversizedConfigurationItemChangeNotification"
    }

    source_identifier = "arn:aws:lambda:us-east-2:464133133330:function:SecurityHubConfigRule"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-elb-cross-zone-load-balancing-enabled-2dd51e3e" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether cross-zone load balancing is enabled for Classic Load Balancers. This control fails if cross-zone load balancing is not enabled for a Classic Load Balancer."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-elb-cross-zone-load-balancing-enabled-2dd51e3e"

  scope {
    compliance_resource_types = ["AWS::ElasticLoadBalancing::LoadBalancer"]
  }

  source {
    owner             = "AWS"
    source_identifier = "ELB_CROSS_ZONE_LOAD_BALANCING_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-elb-deletion-protection-enabled-b3f69f6f" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether Elastic Load Balancing has deletion protection enabled. The rule is NON_COMPLIANT if deletion_protection.enabled is false."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-elb-deletion-protection-enabled-b3f69f6f"

  scope {
    compliance_resource_types = ["AWS::ElasticLoadBalancingV2::LoadBalancer"]
  }

  source {
    owner             = "AWS"
    source_identifier = "ELB_DELETION_PROTECTION_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-elb-logging-enabled-e63f93c5" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether the Application Load Balancer and the Classic Load Balancer have logging enabled. The rule is NON_COMPLIANT if the access_logs.s3.enabled is false or access_logs.S3.bucket is not equal to the s3BucketName that you provided."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-elb-logging-enabled-e63f93c5"

  scope {
    compliance_resource_types = ["AWS::ElasticLoadBalancing::LoadBalancer", "AWS::ElasticLoadBalancingV2::LoadBalancer"]
  }

  source {
    owner             = "AWS"
    source_identifier = "ELB_LOGGING_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-elb-predefined-security-policy-ssl-check-a6b6ddfc" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether your Classic Load Balancer SSL listeners use the predefined policy ELBSecurityPolicy-TLS-1-2-2017-01."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{\"predefinedPolicyName\":\"ELBSecurityPolicy-TLS-1-2-2017-01\"}"
  name             = "securityhub-elb-predefined-security-policy-ssl-check-a6b6ddfc"

  scope {
    compliance_resource_types = ["AWS::ElasticLoadBalancing::LoadBalancer"]
  }

  source {
    owner             = "AWS"
    source_identifier = "ELB_PREDEFINED_SECURITY_POLICY_SSL_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-elb-tls-https-listeners-only-46a56534" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Check whether your Classic Load Balancer listeners are configured with HTTPS or SSL protocol for front-end (client to load balancer)."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-elb-tls-https-listeners-only-46a56534"

  scope {
    compliance_resource_types = ["AWS::ElasticLoadBalancing::LoadBalancer"]
  }

  source {
    owner             = "AWS"
    source_identifier = "ELB_TLS_HTTPS_LISTENERS_ONLY"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-elbv2-listener-encryption-in-transit-c7b6b589" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if listeners for the load balancers are configured with HTTPS or TLS termination. The rule is NON_COMPLIANT if listeners are not configured with HTTPS or TLS termination."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-elbv2-listener-encryption-in-transit-c7b6b589"

  scope {
    compliance_resource_types = ["AWS::ElasticLoadBalancingV2::Listener"]
  }

  source {
    owner             = "AWS"
    source_identifier = "ELBV2_LISTENER_ENCRYPTION_IN_TRANSIT"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-elbv2-multiple-az-cd3256c2" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks if an Elastic Load Balancer V2 has registered instances from multiple Availability Zones (AZ's). This control fails if an Elastic Load Balancer V2 has instances registered in less than 2 AZ's."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-elbv2-multiple-az-cd3256c2"

  scope {
    compliance_resource_types = ["AWS::ElasticLoadBalancingV2::LoadBalancer"]
  }

  source {
    owner             = "AWS"
    source_identifier = "ELBV2_MULTIPLE_AZ"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-elbv2-predefined-security-policy-ssl-check-3447b4f1" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if listeners for Application Load Balancers (ALBs) or Network Load Balancers (NLBs) use certain security policies. The rule is NON_COMPLIANT if an HTTPS listener for an ALB or a TLS listener for a NLB does not use the security policies you specify."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{\"sslPolicies\":\"ELBSecurityPolicy-TLS13-1-3-2021-06,ELBSecurityPolicy-TLS13-1-3-FIPS-2023-04,ELBSecurityPolicy-TLS13-1-2-Res-2021-06,ELBSecurityPolicy-TLS13-1-2-Res-FIPS-2023-04,ELBSecurityPolicy-TLS13-1-2-Res-PQ-2025-09,ELBSecurityPolicy-TLS13-1-3-PQ-2025-09,ELBSecurityPolicy-TLS13-1-2-Res-FIPS-PQ-2025-09,ELBSecurityPolicy-TLS13-1-3-FIPS-PQ-2025-09\"}"
  name             = "securityhub-elbv2-predefined-security-policy-ssl-check-3447b4f1"

  scope {
    compliance_resource_types = ["AWS::ElasticLoadBalancingV2::Listener"]
  }

  source {
    owner             = "AWS"
    source_identifier = "ELBV2_PREDEFINED_SECURITY_POLICY_SSL_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-elbv2-targetgroup-healthcheck-protocol-encrypted-c1de9669" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if Elastic Load Balancing target group health checks use an encrypted protocol (HTTPS). The rule is NON_COMPLIANT if the health check protocol is HTTP or TCP."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-elbv2-targetgroup-healthcheck-protocol-encrypted-c1de9669"

  scope {
    compliance_resource_types = ["AWS::ElasticLoadBalancingV2::TargetGroup"]
  }

  source {
    owner             = "AWS"
    source_identifier = "ELBV2_TARGETGROUP_HEALTHCHECK_PROTOCOL_ENCRYPTED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-elbv2-targetgroup-protocol-encrypted-d6d3b44a" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks the target groups for application and network load balancers use an encrypted transport protocol. The rule is NON_COMPLIANT if configuration.protocol is not HTTPS, TLS, or QUIC. Lambda and ALB target types are not applicable."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-elbv2-targetgroup-protocol-encrypted-d6d3b44a"

  scope {
    compliance_resource_types = ["AWS::ElasticLoadBalancingV2::TargetGroup"]
  }

  source {
    owner             = "AWS"
    source_identifier = "ELBV2_TARGETGROUP_PROTOCOL_ENCRYPTED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-emr-block-public-access-13c33b01" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if an account with Amazon EMR has block public access settings enabled. The rule is NON_COMPLIANT if BlockPublicSecurityGroupRules is false, or if true, ports other than Port 22 are listed in PermittedPublicSecurityGroupRuleRanges."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "TwentyFour_Hours"
  name                        = "securityhub-emr-block-public-access-13c33b01"

  source {
    owner             = "AWS"
    source_identifier = "EMR_BLOCK_PUBLIC_ACCESS"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-emr-master-no-public-ip-ae596e61" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether Amazon Elastic MapReduce (EMR) clusters' master nodes have public IPs. The rule is NON_COMPLIANT if the master node has a public IP."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-emr-master-no-public-ip-ae596e61"

  source {
    owner             = "AWS"
    source_identifier = "EMR_MASTER_NO_PUBLIC_IP"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-emr-security-configuration-encryption-rest-c36e17ba" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if EMR SecurityConfiguration is encrypted at rest. The rule is NON_COMPLIANT if EMR SecurityConfiguration is not encrypted at rest."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-emr-security-configuration-encryption-rest-c36e17ba"

  scope {
    compliance_resource_types = ["AWS::EMR::SecurityConfiguration"]
  }

  source {
    owner             = "AWS"
    source_identifier = "EMR_SECURITY_CONFIGURATION_ENCRYPTION_REST"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-emr-security-configuration-encryption-transit-0034cefd" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if EMR SecurityConfiguration is encrypted in transit. The rule is NON_COMPLIANT if EMR SecurityConfiguration is not encrypted in transit."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-emr-security-configuration-encryption-transit-0034cefd"

  scope {
    compliance_resource_types = ["AWS::EMR::SecurityConfiguration"]
  }

  source {
    owner             = "AWS"
    source_identifier = "EMR_SECURITY_CONFIGURATION_ENCRYPTION_TRANSIT"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-encrypted-volumes-85f19933" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether the EBS volumes that are in an attached state are encrypted. If you specify the ID of a KMS key for encryption using the kmsId parameter, the rule checks if the EBS volumes in an attached state are encrypted with that KMS key."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-encrypted-volumes-85f19933"

  scope {
    compliance_resource_types = ["AWS::EC2::Volume"]
  }

  source {
    owner             = "AWS"
    source_identifier = "ENCRYPTED_VOLUMES"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-fsx-lustre-copy-tags-to-backups-0a82c63e" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if the Amazon FSx for Lustre file systems are configured to copy tags to backups. The rule is NON_COMPLIANT if Lustre file systems are not configured to copy tags to backups."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-fsx-lustre-copy-tags-to-backups-0a82c63e"

  source {
    owner             = "AWS"
    source_identifier = "FSX_LUSTRE_COPY_TAGS_TO_BACKUPS"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-fsx-ontap-deployment-type-check-0a5cf548" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if the Amazon FSx for NetAPP ONTAP file systems are configured with certain deployment types. The rule is NON_COMPLIANT if FSx for NetAPP ONTAP file systems are not configured with the deployment types you specify."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{\"deploymentTypes\":\"MULTI_AZ_1,MULTI_AZ_2\"}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-fsx-ontap-deployment-type-check-0a5cf548"

  source {
    owner             = "AWS"
    source_identifier = "FSX_ONTAP_DEPLOYMENT_TYPE_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-fsx-openzfs-copy-tags-enabled-86697ac9" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if the Amazon FSx for OpenZFS file systems are configured to copy tags to backups and volumes. The rule is NON_COMPLIANT if FSx for OpenZFS file systems are not configured to copy tags to backups and volumes."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "TwentyFour_Hours"
  name                        = "securityhub-fsx-openzfs-copy-tags-enabled-86697ac9"

  source {
    owner             = "AWS"
    source_identifier = "FSX_OPENZFS_COPY_TAGS_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-fsx-openzfs-deployment-type-check-365aaebb" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if the Amazon FSx for OpenZFS file systems are configured with certain deployment types. The rule is NON_COMPLIANT if FSx for OpenZFS file systems are not configured with the deployment types you specify."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{\"deploymentTypes\":\"MULTI_AZ_1\"}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-fsx-openzfs-deployment-type-check-365aaebb"

  source {
    owner             = "AWS"
    source_identifier = "FSX_OPENZFS_DEPLOYMENT_TYPE_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-fsx-windows-deployment-type-check-1fbcd0cc" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if the Amazon FSx for Windows File Server file systems are configured with certain deployment types. The rule is NON_COMPLIANT if Amazon FSx for Windows File Server file systems are not configured with the deployment types you specify."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{\"deploymentTypes\":\"MULTI_AZ_1\"}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-fsx-windows-deployment-type-check-1fbcd0cc"

  source {
    owner             = "AWS"
    source_identifier = "FSX_WINDOWS_DEPLOYMENT_TYPE_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-glue-ml-transform-encrypted-at-rest-f225b493" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if Glue MLTransform is encrypted at rest, The rule is NON_COMPLIANT if Glue MLTransform is not encrypted at rest"

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-glue-ml-transform-encrypted-at-rest-f225b493"

  scope {
    compliance_resource_types = ["AWS::Glue::MLTransform"]
  }

  source {
    owner             = "AWS"
    source_identifier = "GLUE_ML_TRANSFORM_ENCRYPTED_AT_REST"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-glue-spark-job-supported-version-5f9c4c8a" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if an AWS Glue Spark job is running on the specified minimum supported AWS Glue version. The rule is NON_COMPLIANT if the AWS Glue Spark job is not running on the minimum supported AWS Glue version that you specify."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{\"minimumSupportedGlueVersion\":\"3.0\"}"
  name             = "securityhub-glue-spark-job-supported-version-5f9c4c8a"

  scope {
    compliance_resource_types = ["AWS::Glue::Job"]
  }

  source {
    owner             = "AWS"
    source_identifier = "GLUE_SPARK_JOB_SUPPORTED_VERSION"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-guardduty-ec2-protection-runtime-enabled-9dc9f35b" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if ECS Runtime Monitoring with automated agent management is enabled for Amazon GuardDuty detector. The rule is NON_COMPLIANT if the feature is not enabled for your account or at least one member account in your organization."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-guardduty-ec2-protection-runtime-enabled-9dc9f35b"

  source {
    owner             = "AWS"
    source_identifier = "GUARDDUTY_EC2_PROTECTION_RUNTIME_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-guardduty-ecs-protection-runtime-enabled-cf3d1d79" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if ECS Runtime Monitoring with automated agent management is enabled for Amazon GuardDuty detector. The rule is NON_COMPLIANT if the feature is not enabled for your account or at least one member account in your organization."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-guardduty-ecs-protection-runtime-enabled-cf3d1d79"

  source {
    owner             = "AWS"
    source_identifier = "GUARDDUTY_ECS_PROTECTION_RUNTIME_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-guardduty-eks-protection-audit-enabled-156fe6f2" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if Audit Log Monitoring for Amazon Elastic Kubernetes Service (Amazon EKS) is enabled for an Amazon GuardDuty detector in your account. The rule is NON_COMPLIANT if the EKS Audit Log Monitoring feature is not enabled for your account."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-guardduty-eks-protection-audit-enabled-156fe6f2"

  source {
    owner             = "AWS"
    source_identifier = "GUARDDUTY_EKS_PROTECTION_AUDIT_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-guardduty-eks-protection-runtime-enabled-0a81f871" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if Amazon EKS Runtime Monitoring with automated agent management is enabled for an Amazon GuardDuty detector in your account. The rule is NON_COMPLIANT if the EKS Runtime Monitoring with automated agent management is not enabled for your account."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-guardduty-eks-protection-runtime-enabled-0a81f871"

  source {
    owner             = "AWS"
    source_identifier = "GUARDDUTY_EKS_PROTECTION_RUNTIME_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-guardduty-enabled-centralized-3986e980" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This AWS control checks whether Amazon GuardDuty is enabled in your AWS account and region."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-guardduty-enabled-centralized-3986e980"

  source {
    owner             = "AWS"
    source_identifier = "GUARDDUTY_ENABLED_CENTRALIZED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-guardduty-lambda-protection-enabled-bb4408cd" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if Lambda Protection is enabled for an Amazon GuardDuty detector in your account. The rule is NON_COMPLIANT if the Lambda Protection feature in Amazon GuardDuty is not enabled for your account."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-guardduty-lambda-protection-enabled-bb4408cd"

  source {
    owner             = "AWS"
    source_identifier = "GUARDDUTY_LAMBDA_PROTECTION_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-guardduty-malware-protection-enabled-269a8a33" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if Malware Protection is enabled for an Amazon GuardDuty detector in your account. The rule is NON_COMPLIANT if the Malware Protection feature in Amazon GuardDuty is not enabled for your account."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-guardduty-malware-protection-enabled-269a8a33"

  source {
    owner             = "AWS"
    source_identifier = "GUARDDUTY_MALWARE_PROTECTION_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-guardduty-rds-protection-enabled-17ddc4e9" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if Amazon Relational Database Service (Amazon RDS) protection is enabled for an Amazon GuardDuty detector in your account. The rule is NON_COMPLIANT if the Amazon RDS protection feature in Amazon GuardDuty is not enabled for you account."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-guardduty-rds-protection-enabled-17ddc4e9"

  source {
    owner             = "AWS"
    source_identifier = "GUARDDUTY_RDS_PROTECTION_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-guardduty-runtime-monitoring-enabled-affe41a1" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if Runtime Monitoring is enabled for Amazon GuardDuty detector in your account or organization. The rule is NON_COMPLIANT if Runtime Monitoring in GuardDuty is not enabled for your account or at least one member account in your organization."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-guardduty-runtime-monitoring-enabled-affe41a1"

  source {
    owner             = "AWS"
    source_identifier = "GUARDDUTY_RUNTIME_MONITORING_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-guardduty-s3-protection-enabled-edec077b" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if S3 Protection is enabled for an Amazon GuardDuty Detector in your account. The rule is NON_COMPLIANT if the S3 Protection feature in Amazon GuardDuty is not enabled for your account."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-guardduty-s3-protection-enabled-edec077b"

  source {
    owner             = "AWS"
    source_identifier = "GUARDDUTY_S3_PROTECTION_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-iam-customer-policy-blocked-kms-actions-d1b153b4" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks that the managed AWS Identity and Access Management (IAM) policies that you create do not allow blocked actions on all AWS KMS keys. The rule is NON_COMPLIANT if any blocked action is allowed on all AWS KMS keys by the managed IAM policy."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{\"blockedActionsPatterns\":\"kms:Decrypt,kms:ReEncryptFrom\",\"excludePermissionBoundaryPolicy\":\"True\"}"
  name             = "securityhub-iam-customer-policy-blocked-kms-actions-d1b153b4"

  scope {
    compliance_resource_types = ["AWS::IAM::Policy"]
  }

  source {
    owner             = "AWS"
    source_identifier = "IAM_CUSTOMER_POLICY_BLOCKED_KMS_ACTIONS"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-iam-inline-policy-blocked-kms-actions-c3ff2ed9" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks that the inline policies attached to your IAM users, roles, and groups do not allow blocked actions on all AWS Key Management Service (KMS) keys. The rule is NON_COMPLIANT if any blocked action is allowed on all KMS keys in an inline policy."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{\"blockedActionsPatterns\":\"kms:Decrypt,kms:ReEncryptFrom\"}"
  name             = "securityhub-iam-inline-policy-blocked-kms-actions-c3ff2ed9"

  scope {
    compliance_resource_types = ["AWS::IAM::Group", "AWS::IAM::Role", "AWS::IAM::User"]
  }

  source {
    owner             = "AWS"
    source_identifier = "IAM_INLINE_POLICY_BLOCKED_KMS_ACTIONS"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-iam-password-policy-ensure-expires-4f9efb3d" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether the account password policy for IAM users expires passwords within certain days"

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{\"MaxPasswordAge\":\"90\"}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-iam-password-policy-ensure-expires-4f9efb3d"

  source {
    owner             = "AWS"
    source_identifier = "IAM_PASSWORD_POLICY"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-iam-password-policy-lowercase-letter-check-89173b16" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether the account password policy for IAM users requires at least one lowercase character in password."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{\"RequireLowercaseCharacters\":\"true\"}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-iam-password-policy-lowercase-letter-check-89173b16"

  source {
    owner             = "AWS"
    source_identifier = "IAM_PASSWORD_POLICY"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-iam-password-policy-minimum-length-check-3eb3b074" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether the account password policy for IAM users requires minimum password length."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{\"MinimumPasswordLength\":\"14\"}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-iam-password-policy-minimum-length-check-3eb3b074"

  source {
    owner             = "AWS"
    source_identifier = "IAM_PASSWORD_POLICY"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-iam-password-policy-number-check-e6a84838" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether the account password policy for IAM users requires at least one number in password."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{\"RequireNumbers\":\"true\"}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-iam-password-policy-number-check-e6a84838"

  source {
    owner             = "AWS"
    source_identifier = "IAM_PASSWORD_POLICY"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-iam-password-policy-prevent-reuse-check-8188a0fd" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether the account password policy for IAM users prevents password reuse."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{\"PasswordReusePrevention\":\"24\"}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-iam-password-policy-prevent-reuse-check-8188a0fd"

  source {
    owner             = "AWS"
    source_identifier = "IAM_PASSWORD_POLICY"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-iam-password-policy-recommended-defaults-9a1a5dec" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether the account password policy for IAM users meets the specified requirements."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{\"MinimumPasswordLength\":\"8\",\"RequireLowercaseCharacters\":\"true\",\"RequireNumbers\":\"true\",\"RequireUppercaseCharacters\":\"true\",\"RequireSymbols\":\"true\"}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-iam-password-policy-recommended-defaults-9a1a5dec"

  source {
    owner             = "AWS"
    source_identifier = "IAM_PASSWORD_POLICY"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-iam-password-policy-symbol-check-473737f6" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether the account password policy for IAM users requires at least one symbol in password."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{\"RequireSymbols\":\"true\"}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-iam-password-policy-symbol-check-473737f6"

  source {
    owner             = "AWS"
    source_identifier = "IAM_PASSWORD_POLICY"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-iam-password-policy-uppercase-letter-check-07033a0c" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether the account password policy for IAM users requires at least one uppercase character in password."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{\"RequireUppercaseCharacters\":\"true\"}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-iam-password-policy-uppercase-letter-check-07033a0c"

  source {
    owner             = "AWS"
    source_identifier = "IAM_PASSWORD_POLICY"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-iam-policy-no-statements-with-admin-access-f5290668" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether the default version of IAM policies have administrator access"

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{\"excludePermissionBoundaryPolicy\":\"true\"}"
  name             = "securityhub-iam-policy-no-statements-with-admin-access-f5290668"

  scope {
    compliance_resource_types = ["AWS::IAM::Policy"]
  }

  source {
    owner             = "AWS"
    source_identifier = "IAM_POLICY_NO_STATEMENTS_WITH_ADMIN_ACCESS"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-iam-policy-no-statements-with-full-access-e8b0f9f9" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether the IAM identity-based custom policies have Allow statements that grant permissions for all actions on a service. The control fails if any policy statement includes \"Effect\": \"Allow\" with \"Action\": \"Service:*\"."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{\"excludePermissionBoundaryPolicy\":\"True\"}"
  name             = "securityhub-iam-policy-no-statements-with-full-access-e8b0f9f9"

  scope {
    compliance_resource_types = ["AWS::IAM::Policy"]
  }

  source {
    owner             = "AWS"
    source_identifier = "IAM_POLICY_NO_STATEMENTS_WITH_FULL_ACCESS"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-iam-root-access-key-check-dcb839e9" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether the root user access key is available."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-iam-root-access-key-check-dcb839e9"

  source {
    owner             = "AWS"
    source_identifier = "IAM_ROOT_ACCESS_KEY_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-iam-support-policy-in-use-259dfa9b" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks that the 'AWSSupportAccess' managed policy is attached to any IAM user, group, or role."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{\"policyARN\":\"arn:aws:iam::aws:policy/AWSSupportAccess\",\"policyUsageType\":\"ANY\"}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-iam-support-policy-in-use-259dfa9b"

  source {
    owner             = "AWS"
    source_identifier = "IAM_POLICY_IN_USE"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-iam-user-no-policies-check-d7f5305d" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks that none of your IAM users have policies attached. IAM users must inherit permissions from IAM groups or roles."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-iam-user-no-policies-check-d7f5305d"

  scope {
    compliance_resource_types = ["AWS::IAM::User"]
  }

  source {
    owner             = "AWS"
    source_identifier = "IAM_USER_NO_POLICIES_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-iam-user-unused-credentials-check-39b2b8a8" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether your IAM users have passwords or active access keys that were not used within the previous 90 days."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{\"maxCredentialUsageAge\":\"90\"}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-iam-user-unused-credentials-check-39b2b8a8"

  source {
    owner             = "AWS"
    source_identifier = "IAM_USER_UNUSED_CREDENTIALS_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-inspector-ec2-scan-enabled-6ce2f219" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if Amazon Inspector V2 EC2 scanning is activated for your single or multi-account environment to detect potential vulnerabilities and network reachability issues on your EC2 instances. The rule is NON_COMPLIANT if EC2 scanning is not activated."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-inspector-ec2-scan-enabled-6ce2f219"

  source {
    owner             = "AWS"
    source_identifier = "INSPECTOR_EC2_SCAN_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-inspector-ecr-scan-enabled-bf1a4745" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if Amazon Inspector V2 ECR scanning is activated for your single or multi-account environment to detect potential software vulnerabilities in your container images. The rule is NON_COMPLIANT if ECR scanning is not activated."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-inspector-ecr-scan-enabled-bf1a4745"

  source {
    owner             = "AWS"
    source_identifier = "INSPECTOR_ECR_SCAN_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-inspector-lambda-code-scan-enabled-bdef1fad" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if Amazon Inspector V2 Lambda code scanning is activated for your single or multi-account environment to detect potential code vulnerabilities. The rule is NON_COMPLIANT if Lambda code scanning is not activated."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-inspector-lambda-code-scan-enabled-bdef1fad"

  source {
    owner             = "AWS"
    source_identifier = "INSPECTOR_LAMBDA_CODE_SCAN_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-inspector-lambda-standard-scan-enabled-00ec5d05" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if Amazon Inspector V2 Lambda standard scanning is activated for your single or multi-account environment to detect potential software vulnerabilities. The rule is NON_COMPLIANT if Lambda standard scanning is not activated."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-inspector-lambda-standard-scan-enabled-00ec5d05"

  source {
    owner             = "AWS"
    source_identifier = "INSPECTOR_LAMBDA_STANDARD_SCAN_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-kinesis-firehose-delivery-stream-encrypted-ec0eea56" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if Amazon Kinesis Data Firehose delivery streams are encrypted at rest with server-side encryption. The rule is NON_COMPLIANT if a Kinesis Data Firehose delivery stream is not encrypted at rest with server-side encryption."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-kinesis-firehose-delivery-stream-encrypted-ec0eea56"

  source {
    owner             = "AWS"
    source_identifier = "KINESIS_FIREHOSE_DELIVERY_STREAM_ENCRYPTED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-kinesis-stream-backup-retention-check-c1b2904f" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if an Amazon Kinesis Data Stream has its data record retention period set to a specific number of hours. The rule is NON_COMPLIANT if the property 'RetentionPeriodHours' is set to a value less than the value specified by the parameter."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{\"minimumBackupRetentionPeriod\":\"168\"}"
  name             = "securityhub-kinesis-stream-backup-retention-check-c1b2904f"

  scope {
    compliance_resource_types = ["AWS::Kinesis::Stream"]
  }

  source {
    owner             = "AWS"
    source_identifier = "KINESIS_STREAM_BACKUP_RETENTION_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-kinesis-stream-encrypted-aae923b1" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks if Amazon Kinesis streams are encrypted at rest with server-side encryption. This control fails for a Kinesis stream if 'StreamEncryption' is not present."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-kinesis-stream-encrypted-aae923b1"

  scope {
    compliance_resource_types = ["AWS::Kinesis::Stream"]
  }

  source {
    owner             = "AWS"
    source_identifier = "KINESIS_STREAM_ENCRYPTED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-kms-cmk-not-scheduled-for-deletion-2-cb1d4531" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether AWS Key Management Service (KMS) customer managed keys (CMK) are scheduled for deletion. The control fails if a KMS CMK is scheduled for deletion."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-kms-cmk-not-scheduled-for-deletion-2-cb1d4531"

  scope {
    compliance_resource_types = ["AWS::KMS::Key"]
  }

  source {
    owner = "CUSTOM_LAMBDA"

    source_detail {
      event_source = "aws.config"
      message_type = "ConfigurationItemChangeNotification"
    }

    source_detail {
      event_source = "aws.config"
      message_type = "OversizedConfigurationItemChangeNotification"
    }

    source_identifier = "arn:aws:lambda:us-east-2:464133133330:function:SecurityHubConfigRule"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-kms-key-policy-no-public-access-4a29e7ba" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if the AWS KMS key policy allows public access. The rule is NON_COMPLIANT if the KMS key policy allows public access to the KMS key."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-kms-key-policy-no-public-access-4a29e7ba"

  scope {
    compliance_resource_types = ["AWS::KMS::Key"]
  }

  source {
    owner             = "AWS"
    source_identifier = "KMS_KEY_POLICY_NO_PUBLIC_ACCESS"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-lambda-function-public-access-prohibited-12404a5c" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether the AWS Lambda function policy attached to the Lambda resource prohibits public access."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-lambda-function-public-access-prohibited-12404a5c"

  scope {
    compliance_resource_types = ["AWS::Lambda::Function"]
  }

  source {
    owner             = "AWS"
    source_identifier = "LAMBDA_FUNCTION_PUBLIC_ACCESS_PROHIBITED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-lambda-function-settings-check-3cc03dce" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks that the AWS Lambda function settings for runtime, role, timeout, and memory size match the expected values."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{\"runtime\":\"nodejs22.x,nodejs24.x,python3.14,python3.13,python3.12,python3.11,python3.10,java25,java21,java17,java11,java8.al2,dotnet10,dotnet8,ruby3.3,ruby3.4,ruby4.0\"}"
  name             = "securityhub-lambda-function-settings-check-3cc03dce"

  scope {
    compliance_resource_types = ["AWS::Lambda::Function"]
  }

  source {
    owner             = "AWS"
    source_identifier = "LAMBDA_FUNCTION_SETTINGS_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-lambda-vpc-multi-az-check-f8adc307" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks if Lambda has more than one Availability Zone (AZ) associated. The rule fails if only one AZ is associated with the Lambda or the number of availability zones associated is less than number specified in the optional parameter."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-lambda-vpc-multi-az-check-f8adc307"

  scope {
    compliance_resource_types = ["AWS::Lambda::Function"]
  }

  source {
    owner             = "AWS"
    source_identifier = "LAMBDA_VPC_MULTI_AZ_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-macie-auto-sensitive-data-discovery-check-eab26afc" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if automated sensitive data discovery is enabled for Amazon Macie. The rule is NON_COMPLIANT if automated sensitive data discovery is disabled. The rule is APPLICABLE for administrator accounts and NOT_APPLICABLE for member accounts."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "TwentyFour_Hours"
  name                        = "securityhub-macie-auto-sensitive-data-discovery-check-eab26afc"

  source {
    owner             = "AWS"
    source_identifier = "MACIE_AUTO_SENSITIVE_DATA_DISCOVERY_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-macie-status-check-bc6a53d1" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if Amazon Macie is enabled in your account per region. The rule is NON_COMPLIANT if the 'status' attribute is not set to 'ENABLED'."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "TwentyFour_Hours"
  name                        = "securityhub-macie-status-check-bc6a53d1"

  source {
    owner             = "AWS"
    source_identifier = "MACIE_STATUS_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-mariadb-publish-logs-to-cloudwatch-logs-ca681abd" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if Amazon MariaDB database instances are configured to publish logs to Amazon CloudWatch Logs. The rule is NON_COMPLIANT if a database instance is not configured to publish logs to CloudWatch Logs."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{\"logTypes\":\"audit, error\"}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-mariadb-publish-logs-to-cloudwatch-logs-ca681abd"

  source {
    owner             = "AWS"
    source_identifier = "MARIADB_PUBLISH_LOGS_TO_CLOUDWATCH_LOGS"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-mfa-enabled-for-iam-console-access-67548c48" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether AWS Multi-Factor Authentication (MFA) is enabled for all AWS Identity and Access Management (IAM) users that use a console password."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-mfa-enabled-for-iam-console-access-67548c48"

  source {
    owner             = "AWS"
    source_identifier = "MFA_ENABLED_FOR_IAM_CONSOLE_ACCESS"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-mq-cloudwatch-audit-log-enabled-e5894ba7" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if an Amazon MQ broker has CloudWatch audit logging enabled. The rule is NON_COMPLIANT if the broker does not have audit logging enabled."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-mq-cloudwatch-audit-log-enabled-e5894ba7"

  scope {
    compliance_resource_types = ["AWS::AmazonMQ::Broker"]
  }

  source {
    owner             = "AWS"
    source_identifier = "MQ_CLOUDWATCH_AUDIT_LOG_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-msk-cluster-public-access-disabled-aa34f36c" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if public access is disabled on Amazon MSK clusters. The rule is NON_COMPLIANT if public access on an Amazon MSK cluster is not DISABLED."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-msk-cluster-public-access-disabled-aa34f36c"

  scope {
    compliance_resource_types = ["AWS::MSK::Cluster"]
  }

  source {
    owner             = "AWS"
    source_identifier = "MSK_CLUSTER_PUBLIC_ACCESS_DISABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-msk-connect-connector-encrypted-c7a864f7" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if an AWS MSK Connect Connector has encryption in transit to the Apache Kafka cluster enabled. The rule is NON_COMPLIANT if AWS MSK Connect Connector does not have encryption in transit to the Apache Kafka cluster enabled"

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-msk-connect-connector-encrypted-c7a864f7"

  scope {
    compliance_resource_types = ["AWS::KafkaConnect::Connector"]
  }

  source {
    owner = "CUSTOM_LAMBDA"

    source_detail {
      event_source = "aws.config"
      message_type = "ConfigurationItemChangeNotification"
    }

    source_detail {
      event_source = "aws.config"
      message_type = "OversizedConfigurationItemChangeNotification"
    }

    source_identifier = "arn:aws:lambda:us-east-2:464133133330:function:SecurityHubConfigRule"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-msk-connect-connector-logging-enabled-f6d87403" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if Amazon MSK Connector has logging enabled to any one of the log destinations. The rule is NON_COMPLIANT if Amazon MSK Connector does not have logging enabled."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-msk-connect-connector-logging-enabled-f6d87403"

  scope {
    compliance_resource_types = ["AWS::KafkaConnect::Connector"]
  }

  source {
    owner             = "AWS"
    source_identifier = "MSK_CONNECT_CONNECTOR_LOGGING_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-msk-in-cluster-node-require-tls-1979fbeb" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if an Amazon MSK cluster enforces encryption in transit using HTTPS (TLS) with the broker nodes of the cluster. The rule is NON_COMPLIANT if plain text communication is enabled for in-cluster broker node connections."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-msk-in-cluster-node-require-tls-1979fbeb"

  scope {
    compliance_resource_types = ["AWS::MSK::Cluster"]
  }

  source {
    owner             = "AWS"
    source_identifier = "MSK_IN_CLUSTER_NODE_REQUIRE_TLS"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-msk-unrestricted-access-check-842981ed" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if an Amazon MSK Cluster has unauthenticated access disabled. The rule is NON_COMPLIANT if Amazon MSK Cluster has unauthenticated access enabled."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-msk-unrestricted-access-check-842981ed"

  scope {
    compliance_resource_types = ["AWS::MSK::Cluster"]
  }

  source {
    owner             = "AWS"
    source_identifier = "MSK_UNRESTRICTED_ACCESS_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-multi-region-cloud-trail-enabled-338cfcaa" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether AWS CloudTrail is enabled in your AWS account. Optionally, you can specify which S3 bucket, SNS topic, and Amazon CloudWatch Logs ARN to use."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{\"readWriteType\":\"ALL\",\"includeManagementEvents\":\"true\"}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-multi-region-cloud-trail-enabled-338cfcaa"

  source {
    owner             = "AWS"
    source_identifier = "MULTI_REGION_CLOUD_TRAIL_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-nacl-no-unrestricted-ssh-rdp-dcf4dfc3" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks if default ports for SSH/RDP ingress traffic for network access control lists (NACLs) is unrestricted. The rule fails if a NACL inbound entry allows a source CIDR block of '0.0.0.0/0' or '::/0' for ports 22 or 3389"

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-nacl-no-unrestricted-ssh-rdp-dcf4dfc3"

  scope {
    compliance_resource_types = ["AWS::EC2::NetworkAcl"]
  }

  source {
    owner             = "AWS"
    source_identifier = "NACL_NO_UNRESTRICTED_SSH_RDP"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-neptune-cluster-backup-retention-check-8e66e210" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if an Amazon Neptune DB cluster retention period is set to a specific number of days. The rule is NON_COMPLIANT if the retention period is less than the value specified by the parameter."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-neptune-cluster-backup-retention-check-8e66e210"

  scope {
    compliance_resource_types = ["AWS::RDS::DBCluster"]
  }

  source {
    owner             = "AWS"
    source_identifier = "NEPTUNE_CLUSTER_BACKUP_RETENTION_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-neptune-cluster-cloudwatch-log-export-enabled-db97ac67" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if an Amazon Neptune cluster has CloudWatch Logs export enabled for audit logs. The rule is NON_COMPLIANT if a Neptune cluster does not have CloudWatch Logs export enabled for audit logs."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-neptune-cluster-cloudwatch-log-export-enabled-db97ac67"

  scope {
    compliance_resource_types = ["AWS::RDS::DBCluster"]
  }

  source {
    owner             = "AWS"
    source_identifier = "NEPTUNE_CLUSTER_CLOUDWATCH_LOG_EXPORT_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-neptune-cluster-copy-tags-to-snapshot-enabled-c3a8480d" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if an Amazon Neptune cluster is configured to copy all tags to snapshots when the snapshots are created. The rule is NON_COMPLIANT if 'copyTagsToSnapshot' is set to false."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-neptune-cluster-copy-tags-to-snapshot-enabled-c3a8480d"

  scope {
    compliance_resource_types = ["AWS::RDS::DBCluster"]
  }

  source {
    owner             = "AWS"
    source_identifier = "NEPTUNE_CLUSTER_COPY_TAGS_TO_SNAPSHOT_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-neptune-cluster-deletion-protection-enabled-645a87cf" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if an Amazon Neptune DB cluster has deletion protection enabled. The rule is NON_COMPLIANT if an Amazon Neptune DB cluster has the 'deletionProtection' field set to false."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-neptune-cluster-deletion-protection-enabled-645a87cf"

  scope {
    compliance_resource_types = ["AWS::RDS::DBCluster"]
  }

  source {
    owner             = "AWS"
    source_identifier = "NEPTUNE_CLUSTER_DELETION_PROTECTION_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-neptune-cluster-encrypted-2df29af2" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if storage encryption is enabled for your Amazon Neptune DB clusters. The rule is NON_COMPLIANT if storage encryption is not enabled."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-neptune-cluster-encrypted-2df29af2"

  scope {
    compliance_resource_types = ["AWS::RDS::DBCluster"]
  }

  source {
    owner             = "AWS"
    source_identifier = "NEPTUNE_CLUSTER_ENCRYPTED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-neptune-cluster-iam-database-authentication-41702523" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if an Amazon Neptune DB cluster has AWS Identity and Access Management (IAM) database authentication enabled. The rule is NON_COMPLIANT if an Amazon Neptune DB cluster does not have IAM database authentication enabled."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-neptune-cluster-iam-database-authentication-41702523"

  scope {
    compliance_resource_types = ["AWS::RDS::DBCluster"]
  }

  source {
    owner             = "AWS"
    source_identifier = "NEPTUNE_CLUSTER_IAM_DATABASE_AUTHENTICATION"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-neptune-cluster-snapshot-encrypted-117add97" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if an Amazon Neptune DB cluster has snapshots encrypted. The rule is NON_COMPLIANT if a Neptune cluster does not have snapshots encrypted."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-neptune-cluster-snapshot-encrypted-117add97"

  scope {
    compliance_resource_types = ["AWS::RDS::DBClusterSnapshot"]
  }

  source {
    owner             = "AWS"
    source_identifier = "NEPTUNE_CLUSTER_SNAPSHOT_ENCRYPTED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-neptune-cluster-snapshot-public-prohibited-89fe38e2" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if an Amazon Neptune manual DB cluster snapshot is public. The rule is NON_COMPLIANT if any existing or new Neptune cluster snapshot is public."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-neptune-cluster-snapshot-public-prohibited-89fe38e2"

  scope {
    compliance_resource_types = ["AWS::RDS::DBClusterSnapshot"]
  }

  source {
    owner             = "AWS"
    source_identifier = "NEPTUNE_CLUSTER_SNAPSHOT_PUBLIC_PROHIBITED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-netfw-deletion-protection-enabled-2efc05fa" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if AWS Network Firewall has deletion protection enabled. The rule is NON_COMPLIANT if Network Firewall does not have deletion protection enabled."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-netfw-deletion-protection-enabled-2efc05fa"

  scope {
    compliance_resource_types = ["AWS::NetworkFirewall::Firewall"]
  }

  source {
    owner             = "AWS"
    source_identifier = "NETFW_DELETION_PROTECTION_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-netfw-logging-enabled-faa1bb43" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if AWS Network Firewall firewalls have logging enabled. The rule is NON_COMPLIANT if a logging type is not configured. You can specify which logging type you want the rule to check."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-netfw-logging-enabled-faa1bb43"

  source {
    owner             = "AWS"
    source_identifier = "NETFW_LOGGING_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-netfw-policy-default-action-fragment-packets-ed7144e6" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether the default stateless action for fragmented packets for a Network Firewall policy is DROP or FORWARD. The control fails if PASS is selected."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{\"statelessFragmentDefaultActions\":\"aws:drop,aws:forward_to_sfe\"}"
  name             = "securityhub-netfw-policy-default-action-fragment-packets-ed7144e6"

  scope {
    compliance_resource_types = ["AWS::NetworkFirewall::FirewallPolicy"]
  }

  source {
    owner             = "AWS"
    source_identifier = "NETFW_POLICY_DEFAULT_ACTION_FRAGMENT_PACKETS"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-netfw-policy-default-action-full-packets-9bc0768b" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether the default stateless action for full packets for a Network Firewall policy is DROP or FORWARD. This control fails if DROP or FORWARD is not selected."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{\"statelessDefaultActions\":\"aws:drop,aws:forward_to_sfe\"}"
  name             = "securityhub-netfw-policy-default-action-full-packets-9bc0768b"

  scope {
    compliance_resource_types = ["AWS::NetworkFirewall::FirewallPolicy"]
  }

  source {
    owner             = "AWS"
    source_identifier = "NETFW_POLICY_DEFAULT_ACTION_FULL_PACKETS"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-netfw-policy-rule-group-associated-21d96c26" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether there are any stateful or stateless rule groups associated with a given firewall policy. The control fails if no stateful or stateless rule groups are assigned."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-netfw-policy-rule-group-associated-21d96c26"

  scope {
    compliance_resource_types = ["AWS::NetworkFirewall::FirewallPolicy"]
  }

  source {
    owner             = "AWS"
    source_identifier = "NETFW_POLICY_RULE_GROUP_ASSOCIATED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-netfw-stateless-rule-group-not-empty-ac3fb1ef" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks if a Stateless Network Firewall Rule Group contains rules. The rule will fail if there are no rules in a Stateless Network Firewall Rule Group."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-netfw-stateless-rule-group-not-empty-ac3fb1ef"

  scope {
    compliance_resource_types = ["AWS::NetworkFirewall::RuleGroup"]
  }

  source {
    owner             = "AWS"
    source_identifier = "NETFW_STATELESS_RULE_GROUP_NOT_EMPTY"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-netfw-subnet-change-protection-enabled-b01dc3fb" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if AWS Network Firewall has subnet change protection enabled. The rule is NON_COMPLIANT if subnet change protection is not enabled."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-netfw-subnet-change-protection-enabled-b01dc3fb"

  scope {
    compliance_resource_types = ["AWS::NetworkFirewall::Firewall"]
  }

  source {
    owner             = "AWS"
    source_identifier = "NETFW_SUBNET_CHANGE_PROTECTION_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-opensearch-access-control-enabled-ecd355bb" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether Amazon OpenSearch Service domains have fine-grained access control enabled. This control fails if AdvancedSecurityOptions is not enabled for the OpenSearch Service domain."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-opensearch-access-control-enabled-ecd355bb"

  scope {
    compliance_resource_types = ["AWS::OpenSearch::Domain"]
  }

  source {
    owner             = "AWS"
    source_identifier = "OPENSEARCH_ACCESS_CONTROL_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-opensearch-audit-logging-enabled-8b3c171e" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether Amazon OpenSearch Service domains have audit logging enabled."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-opensearch-audit-logging-enabled-8b3c171e"

  scope {
    compliance_resource_types = ["AWS::OpenSearch::Domain"]
  }

  source {
    owner             = "AWS"
    source_identifier = "OPENSEARCH_AUDIT_LOGGING_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-opensearch-data-node-fault-tolerance-f76f8616" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether Amazon OpenSearch Service domains are configured with at least three data nodes and \"zoneAwarenessEnabled\" is true."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-opensearch-data-node-fault-tolerance-f76f8616"

  scope {
    compliance_resource_types = ["AWS::OpenSearch::Domain"]
  }

  source {
    owner             = "AWS"
    source_identifier = "OPENSEARCH_DATA_NODE_FAULT_TOLERANCE"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-opensearch-encrypted-at-rest-8e9d34ba" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether Amazon OpenSearch domains have encryption-at-rest configuration enabled. The check fails if encryption at rest is not enabled."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-opensearch-encrypted-at-rest-8e9d34ba"

  scope {
    compliance_resource_types = ["AWS::OpenSearch::Domain"]
  }

  source {
    owner             = "AWS"
    source_identifier = "OPENSEARCH_ENCRYPTED_AT_REST"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-opensearch-https-required-ae3e5f19" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether connections to OpenSearch domains are using HTTPS. The rule is NON_COMPLIANT if the Amazon OpenSearch domain 'EnforceHTTPS' is not 'true' or is 'true' and 'TLSSecurityPolicy' is not in 'tlsPolicies'."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{\"tlsPolicies\":\"Policy-Min-TLS-1-2-PFS-2023-10\"}"
  name             = "securityhub-opensearch-https-required-ae3e5f19"

  scope {
    compliance_resource_types = ["AWS::OpenSearch::Domain"]
  }

  source {
    owner             = "AWS"
    source_identifier = "OPENSEARCH_HTTPS_REQUIRED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-opensearch-in-vpc-only-5bb8b3c5" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks Amazon OpenSearch Service domains are in an Amazon Virtual Private Cloud (VPC)."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-opensearch-in-vpc-only-5bb8b3c5"

  scope {
    compliance_resource_types = ["AWS::OpenSearch::Domain"]
  }

  source {
    owner             = "AWS"
    source_identifier = "OPENSEARCH_IN_VPC_ONLY"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-opensearch-logs-to-cloudwatch-94d6a19d" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether Amazon OpenSearch domains are configured to send error logs to CloudWatch Logs. This control fails if error logging to CloudWatch is not enabled for a domain."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{\"logTypes\":\"error\"}"
  name             = "securityhub-opensearch-logs-to-cloudwatch-94d6a19d"

  scope {
    compliance_resource_types = ["AWS::OpenSearch::Domain"]
  }

  source {
    owner             = "AWS"
    source_identifier = "OPENSEARCH_LOGS_TO_CLOUDWATCH"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-opensearch-node-to-node-encryption-check-766d5523" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether Amazon OpenSearch domains have node-to-node encryption enabled. This control fails if node-to-node encryption is disabled on the domain."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-opensearch-node-to-node-encryption-check-766d5523"

  scope {
    compliance_resource_types = ["AWS::OpenSearch::Domain"]
  }

  source {
    owner             = "AWS"
    source_identifier = "OPENSEARCH_NODE_TO_NODE_ENCRYPTION_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-opensearch-update-check-717b3e7e" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if Amazon OpenSearch Service version updates are available but not installed. The rule is NON_COMPLIANT for an OpenSearch domain if the latest software updates are not installed."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-opensearch-update-check-717b3e7e"

  scope {
    compliance_resource_types = ["AWS::OpenSearch::Domain"]
  }

  source {
    owner             = "AWS"
    source_identifier = "OPENSEARCH_UPDATE_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-rds-aurora-mysql-audit-logging-enabled-e0d218c4" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if Amazon Aurora MySQL-Compatible Edition clusters are configured to publish audit logs to Amazon CloudWatch Logs. The rule is NON_COMPLIANT if Aurora MySQL-Compatible Edition clusters do not have audit log publishing configured."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-rds-aurora-mysql-audit-logging-enabled-e0d218c4"

  scope {
    compliance_resource_types = ["AWS::RDS::DBCluster"]
  }

  source {
    owner             = "AWS"
    source_identifier = "RDS_AURORA_MYSQL_AUDIT_LOGGING_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-rds-aurora-postgresql-logs-to-cloudwatch-6120d032" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if an Amazon Aurora PostgreSQL DB cluster is configured to publish PostgreSQL logs to Amazon CloudWatch Logs. This rule is NON_COMPLIANT if the DB cluster is not configured to publish PostgreSQL logs to Amazon CloudWatch Logs."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-rds-aurora-postgresql-logs-to-cloudwatch-6120d032"

  scope {
    compliance_resource_types = ["AWS::RDS::DBCluster"]
  }

  source {
    owner             = "AWS"
    source_identifier = "RDS_AURORA_POSTGRESQL_LOGS_TO_CLOUDWATCH"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-rds-automatic-minor-version-upgrade-enabled-f7bfa45f" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks if automatic minor version upgrades are enabled for the Amazon RDS database instance."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-rds-automatic-minor-version-upgrade-enabled-f7bfa45f"

  scope {
    compliance_resource_types = ["AWS::RDS::DBInstance"]
  }

  source {
    owner             = "AWS"
    source_identifier = "RDS_AUTOMATIC_MINOR_VERSION_UPGRADE_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-rds-cluster-auto-minor-version-upgrade-enable-17f0b355" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if automatic minor version upgrades are enabled for Amazon RDS Multi-AZ cluster deployments. The rule is NON_COMPLIANT if autoMinorVersionUpgrade is set to false."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-rds-cluster-auto-minor-version-upgrade-enable-17f0b355"

  scope {
    compliance_resource_types = ["AWS::RDS::DBCluster"]
  }

  source {
    owner             = "AWS"
    source_identifier = "RDS_CLUSTER_AUTO_MINOR_VERSION_UPGRADE_ENABLE"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-rds-cluster-backup-retention-check-97e3e2f4" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if Amazon RDS DB clusters have a backup retention period of at least 7 days (or parameter value). The rule is NON_COMPLIANT if the backup retention period is less than the specified value."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{\"minimumBackupRetentionPeriod\":\"7\"}"
  name             = "securityhub-rds-cluster-backup-retention-check-97e3e2f4"

  scope {
    compliance_resource_types = ["AWS::RDS::DBCluster"]
  }

  source {
    owner             = "AWS"
    source_identifier = "RDS_CLUSTER_BACKUP_RETENTION_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-rds-cluster-copy-tags-to-snapshots-enabled-a5ff5795" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether RDS DB clusters are configured to copy all tags to snapshots when the snapshots are created."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{\"version\":\"1.1\"}"
  name             = "securityhub-rds-cluster-copy-tags-to-snapshots-enabled-a5ff5795"

  scope {
    compliance_resource_types = ["AWS::RDS::DBCluster"]
  }

  source {
    owner = "CUSTOM_LAMBDA"

    source_detail {
      event_source = "aws.config"
      message_type = "ConfigurationItemChangeNotification"
    }

    source_detail {
      event_source = "aws.config"
      message_type = "OversizedConfigurationItemChangeNotification"
    }

    source_identifier = "arn:aws:lambda:us-east-2:464133133330:function:SecurityHubConfigRule"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-rds-cluster-default-admin-check-6d7f0f94" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether an RDS database cluster has changed the admin username from its default value. This rule will fail if the admin username is set to the default value."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-rds-cluster-default-admin-check-6d7f0f94"

  scope {
    compliance_resource_types = ["AWS::RDS::DBCluster"]
  }

  source {
    owner             = "AWS"
    source_identifier = "RDS_CLUSTER_DEFAULT_ADMIN_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-rds-cluster-deletion-protection-enabled-c008b692" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if an Amazon Relational Database Service (Amazon RDS) cluster has deletion protection enabled. This rule is NON_COMPLIANT if an RDS cluster does not have deletion protection enabled."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-rds-cluster-deletion-protection-enabled-c008b692"

  scope {
    compliance_resource_types = ["AWS::RDS::DBCluster"]
  }

  source {
    owner             = "AWS"
    source_identifier = "RDS_CLUSTER_DELETION_PROTECTION_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-rds-cluster-encrypted-at-rest-fe16126c" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if an Amazon Relational Database Service (Amazon RDS) cluster is encrypted at rest. The rule is NON_COMPLIANT if an Amazon RDS cluster is not encrypted at rest."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-rds-cluster-encrypted-at-rest-fe16126c"

  scope {
    compliance_resource_types = ["AWS::RDS::DBCluster"]
  }

  source {
    owner             = "AWS"
    source_identifier = "RDS_CLUSTER_ENCRYPTED_AT_REST"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-rds-cluster-event-notifications-configured-9bad1887" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether an Amazon RDS Event subscription for RDS clusters is configured to notify on event categories of both \"maintenance\" and \"failure\"."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-rds-cluster-event-notifications-configured-9bad1887"

  scope {
    compliance_resource_types = ["AWS::RDS::EventSubscription"]
  }

  source {
    owner = "CUSTOM_LAMBDA"

    source_detail {
      event_source = "aws.config"
      message_type = "ConfigurationItemChangeNotification"
    }

    source_detail {
      event_source = "aws.config"
      message_type = "OversizedConfigurationItemChangeNotification"
    }

    source_identifier = "arn:aws:lambda:us-east-2:464133133330:function:SecurityHubConfigRule"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-rds-cluster-iam-authentication-enabled-09d46c69" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if an Amazon RDS Cluster has AWS Identity and Access Management (IAM) authentication enabled. The rule is NON_COMPLIANT if an RDS Cluster does not have IAM authentication enabled."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-rds-cluster-iam-authentication-enabled-09d46c69"

  scope {
    compliance_resource_types = ["AWS::RDS::DBCluster"]
  }

  source {
    owner             = "AWS"
    source_identifier = "RDS_CLUSTER_IAM_AUTHENTICATION_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-rds-cluster-multi-az-enabled-a514ecb4" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks if RDS DB clusters are configured with multi-az."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-rds-cluster-multi-az-enabled-a514ecb4"

  scope {
    compliance_resource_types = ["AWS::RDS::DBCluster"]
  }

  source {
    owner             = "AWS"
    source_identifier = "RDS_CLUSTER_MULTI_AZ_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-rds-enhanced-monitoring-enabled-2edc05e3" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether enhanced monitoring is enabled for Amazon Relational Database Service (Amazon RDS) instances."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-rds-enhanced-monitoring-enabled-2edc05e3"

  scope {
    compliance_resource_types = ["AWS::RDS::DBInstance"]
  }

  source {
    owner             = "AWS"
    source_identifier = "RDS_ENHANCED_MONITORING_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-rds-global-cluster-aurora-mysql-supported-version-b398f762" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if an Amazon Aurora MySQL global database is running on a specified minimum supported engine version. The rule is NON_COMPLIANT if the database is not running on the minimum supported engine version that you specify."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{\"longTermSupportVersion\":\"8.0.mysql_aurora.3.04.0,8.0.mysql_aurora.3.04.1,8.0.mysql_aurora.3.04.2,8.0.mysql_aurora.3.04.3\",\"minSupportedEngineVersion\":\"8.0.mysql_aurora.3.08.0\"}"
  name             = "securityhub-rds-global-cluster-aurora-mysql-supported-version-b398f762"

  scope {
    compliance_resource_types = ["AWS::RDS::GlobalCluster"]
  }

  source {
    owner             = "AWS"
    source_identifier = "RDS_GLOBAL_CLUSTER_AURORA_MYSQL_SUPPORTED_VERSION"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-rds-instance-copy-tags-to-snapshots-enabled-d36cfaf8" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether RDS DB instances are configured to copy all tags to snapshots when the snapshots are created."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-rds-instance-copy-tags-to-snapshots-enabled-d36cfaf8"

  scope {
    compliance_resource_types = ["AWS::RDS::DBInstance"]
  }

  source {
    owner = "CUSTOM_LAMBDA"

    source_detail {
      event_source = "aws.config"
      message_type = "ConfigurationItemChangeNotification"
    }

    source_detail {
      event_source = "aws.config"
      message_type = "OversizedConfigurationItemChangeNotification"
    }

    source_identifier = "arn:aws:lambda:us-east-2:464133133330:function:SecurityHubConfigRule"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-rds-instance-default-admin-check-f39fd3e0" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether an Amazon RDS database instance has changed the admin username from its default value. This rule will only run on RDS database instances. The rule will fail if the admin username is set to the default value."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-rds-instance-default-admin-check-f39fd3e0"

  scope {
    compliance_resource_types = ["AWS::RDS::DBInstance"]
  }

  source {
    owner             = "AWS"
    source_identifier = "RDS_INSTANCE_DEFAULT_ADMIN_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-rds-instance-deletion-protection-enabled-a0cba147" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if an Amazon Relational Database Service (Amazon RDS) instance has deletion protection enabled."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{\"databaseEngines\":\"mariadb,mysql,custom-oracle-ee,oracle-ee-cdb,oracle-se2-cdb,oracle-ee,oracle-se2,oracle-se1,oracle-se,postgres,sqlserver-ee,sqlserver-se,sqlserver-ex,sqlserver-web\"}"
  name             = "securityhub-rds-instance-deletion-protection-enabled-a0cba147"

  scope {
    compliance_resource_types = ["AWS::RDS::DBInstance"]
  }

  source {
    owner             = "AWS"
    source_identifier = "RDS_INSTANCE_DELETION_PROTECTION_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-rds-instance-event-notifications-configured-4817d2cf" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether an Amazon RDS Event subscription for RDS instances is configured to notify on event categories of both \"maintenance\", \"configuration change\", and \"failure\"."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-rds-instance-event-notifications-configured-4817d2cf"

  scope {
    compliance_resource_types = ["AWS::RDS::EventSubscription"]
  }

  source {
    owner = "CUSTOM_LAMBDA"

    source_detail {
      event_source = "aws.config"
      message_type = "ConfigurationItemChangeNotification"
    }

    source_detail {
      event_source = "aws.config"
      message_type = "OversizedConfigurationItemChangeNotification"
    }

    source_identifier = "arn:aws:lambda:us-east-2:464133133330:function:SecurityHubConfigRule"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-rds-instance-iam-authentication-enabled-c9180f7d" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if an Amazon Relational Database Service (Amazon RDS) instance has AWS Identity and Access Management (IAM) authentication enabled."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-rds-instance-iam-authentication-enabled-c9180f7d"

  scope {
    compliance_resource_types = ["AWS::RDS::DBInstance"]
  }

  source {
    owner             = "AWS"
    source_identifier = "RDS_INSTANCE_IAM_AUTHENTICATION_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-rds-instance-public-access-check-fb838b9f" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Check whether the Amazon Relational Database Service instances are not publicly accessible."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-rds-instance-public-access-check-fb838b9f"

  scope {
    compliance_resource_types = ["AWS::RDS::DBInstance"]
  }

  source {
    owner             = "AWS"
    source_identifier = "RDS_INSTANCE_PUBLIC_ACCESS_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-rds-instance-subnet-igw-check-657ccd79" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if RDS DB instances are deployed in a public subnet with a route to the internet gateway. The rule is NON_COMPLIANT if RDS DB instances is deployed in a public subnet"

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-rds-instance-subnet-igw-check-657ccd79"

  source {
    owner             = "AWS"
    source_identifier = "RDS_INSTANCE_SUBNET_IGW_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-rds-logging-enabled-a0e7ed6c" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks that respective logs of Amazon Relational Database Service (Amazon RDS) are enabled. The rule is NON_COMPLIANT if any log types are not enabled."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-rds-logging-enabled-a0e7ed6c"

  scope {
    compliance_resource_types = ["AWS::RDS::DBInstance"]
  }

  source {
    owner             = "AWS"
    source_identifier = "RDS_LOGGING_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-rds-mariadb-instance-encrypted-in-transit-b1a5964f" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if connections to Amazon RDS for MariaDB DB instances with engine version greater than or equal to 10.5 use encryption in transit. The rule is NON_COMPLIANT if the DB parameter group is not in-sync or if require_secure_transport is not set to ON."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-rds-mariadb-instance-encrypted-in-transit-b1a5964f"

  source {
    owner             = "AWS"
    source_identifier = "RDS_MARIADB_INSTANCE_ENCRYPTED_IN_TRANSIT"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-rds-multi-az-support-821b4621" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether high availability is enabled for your RDS DB instances."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-rds-multi-az-support-821b4621"

  scope {
    compliance_resource_types = ["AWS::RDS::DBInstance"]
  }

  source {
    owner             = "AWS"
    source_identifier = "RDS_MULTI_AZ_SUPPORT"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-rds-mysql-cluster-copy-tags-to-snapshot-check-fc784c23" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if Amazon Relational Database Service (Amazon RDS) MySQL DB clusters are configured to copy tags to snapshots. The rule is NON_COMPLIANT if an Amazon RDS MySQL DB cluster is not configured to copy tags to snapshots."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-rds-mysql-cluster-copy-tags-to-snapshot-check-fc784c23"

  scope {
    compliance_resource_types = ["AWS::RDS::DBCluster"]
  }

  source {
    owner             = "AWS"
    source_identifier = "RDS_MYSQL_CLUSTER_COPY_TAGS_TO_SNAPSHOT_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-rds-mysql-instance-encrypted-in-transit-d4cc9ad0" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if connections to Amazon RDS for MySQL database instances are configured to use encryption in transit. The rule is NON_COMPLIANT if the associated database parameter group is not in-sync or if the require_secure_transport parameter is not set to ON"

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-rds-mysql-instance-encrypted-in-transit-d4cc9ad0"

  source {
    owner             = "AWS"
    source_identifier = "RDS_MYSQL_INSTANCE_ENCRYPTED_IN_TRANSIT"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-rds-no-default-ports-a645291a" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether RDS instances use the default port of that database engine."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-rds-no-default-ports-a645291a"

  scope {
    compliance_resource_types = ["AWS::RDS::DBInstance"]
  }

  source {
    owner = "CUSTOM_LAMBDA"

    source_detail {
      event_source = "aws.config"
      message_type = "ConfigurationItemChangeNotification"
    }

    source_detail {
      event_source = "aws.config"
      message_type = "OversizedConfigurationItemChangeNotification"
    }

    source_identifier = "arn:aws:lambda:us-east-2:464133133330:function:SecurityHubConfigRule"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-rds-pg-event-notifications-configured-a7634f7f" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether an Amazon RDS Event subscription for RDS parameter groups is configured to notify on event category of \"configuration change\"."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-rds-pg-event-notifications-configured-a7634f7f"

  scope {
    compliance_resource_types = ["AWS::RDS::EventSubscription"]
  }

  source {
    owner = "CUSTOM_LAMBDA"

    source_detail {
      event_source = "aws.config"
      message_type = "ConfigurationItemChangeNotification"
    }

    source_detail {
      event_source = "aws.config"
      message_type = "OversizedConfigurationItemChangeNotification"
    }

    source_identifier = "arn:aws:lambda:us-east-2:464133133330:function:SecurityHubConfigRule"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-rds-pgsql-cluster-copy-tags-to-snapshot-check-7ca1747b" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if Amazon Relational Database Service (Amazon RDS) PostgreSQL DB clusters are configured to copy tags to snapshots. The rule is NON_COMPLIANT if an RDS PostgreSQL DB cluster's CopyTagsToSnapshot property is set to false."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-rds-pgsql-cluster-copy-tags-to-snapshot-check-7ca1747b"

  scope {
    compliance_resource_types = ["AWS::RDS::DBCluster"]
  }

  source {
    owner             = "AWS"
    source_identifier = "RDS_PGSQL_CLUSTER_COPY_TAGS_TO_SNAPSHOT_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-rds-postgres-instance-encrypted-in-transit-8915352a" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if connections to Amazon RDS PostgreSQL database instances are configured to use encryption in transit. The rule is NON_COMPLIANT if the associated database parameter group is not in-sync or if the rds.force_ssl parameter is not set to ON."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-rds-postgres-instance-encrypted-in-transit-8915352a"

  source {
    owner             = "AWS"
    source_identifier = "RDS_POSTGRES_INSTANCE_ENCRYPTED_IN_TRANSIT"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-rds-postgresql-logs-to-cloudwatch-32a1ebfe" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if an Amazon PostgreSQL DB instance is configured to publish logs to Amazon CloudWatch Logs. The rule is NON_COMPLIANT if the DB instance is not configured to publish logs to Amazon CloudWatch Logs."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{\"logTypes\":\"postgresql\"}"
  name             = "securityhub-rds-postgresql-logs-to-cloudwatch-32a1ebfe"

  scope {
    compliance_resource_types = ["AWS::RDS::DBInstance"]
  }

  source {
    owner             = "AWS"
    source_identifier = "RDS_POSTGRESQL_LOGS_TO_CLOUDWATCH"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-rds-proxy-tls-encryption-1d84a80f" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if Amazon RDS proxies enforce TLS for all connections. The rule is NON_COMPLIANT if an Amazon RDS proxy does not have TLS enforced for all connections."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-rds-proxy-tls-encryption-1d84a80f"

  source {
    owner             = "AWS"
    source_identifier = "RDS_PROXY_TLS_ENCRYPTION"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-rds-sg-event-notifications-configured-0c6aa78a" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether an Amazon RDS Event subscription for RDS security groups is configured to notify on event categories of both \"configuration change\" and \"failure\"."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-rds-sg-event-notifications-configured-0c6aa78a"

  scope {
    compliance_resource_types = ["AWS::RDS::EventSubscription"]
  }

  source {
    owner = "CUSTOM_LAMBDA"

    source_detail {
      event_source = "aws.config"
      message_type = "ConfigurationItemChangeNotification"
    }

    source_detail {
      event_source = "aws.config"
      message_type = "OversizedConfigurationItemChangeNotification"
    }

    source_identifier = "arn:aws:lambda:us-east-2:464133133330:function:SecurityHubConfigRule"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-rds-snapshot-encrypted-b2f9136c" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether Amazon Relational Database Service (Amazon RDS) DB snapshots are encrypted. The rule is NON_COMPLIANT, if Amazon RDS DB snapshots are not encrypted."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-rds-snapshot-encrypted-b2f9136c"

  scope {
    compliance_resource_types = ["AWS::RDS::DBClusterSnapshot", "AWS::RDS::DBSnapshot"]
  }

  source {
    owner             = "AWS"
    source_identifier = "RDS_SNAPSHOT_ENCRYPTED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-rds-snapshots-public-prohibited-3030dfae" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if Amazon Relational Database Service (Amazon RDS) snapshots are public."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-rds-snapshots-public-prohibited-3030dfae"

  scope {
    compliance_resource_types = ["AWS::RDS::DBClusterSnapshot", "AWS::RDS::DBSnapshot"]
  }

  source {
    owner             = "AWS"
    source_identifier = "RDS_SNAPSHOTS_PUBLIC_PROHIBITED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-rds-sql-server-logs-to-cloudwatch-b6dbbc16" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if an Amazon SQL Server DB instance is configured to publish logs to Amazon CloudWatch Logs. This rule is NON_COMPLIANT if the DB instance is not configured to publish logs to Amazon CloudWatch Logs."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{\"logTypes\":\"agent, error\"}"
  name             = "securityhub-rds-sql-server-logs-to-cloudwatch-b6dbbc16"

  scope {
    compliance_resource_types = ["AWS::RDS::DBInstance"]
  }

  source {
    owner             = "AWS"
    source_identifier = "RDS_SQL_SERVER_LOGS_TO_CLOUDWATCH"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-rds-sqlserver-encrypted-in-transit-a9ff0d77" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if connections to Amazon RDS SQL server database instances are configured to use encryption in transit. The rule is NON_COMPLIANT if the DB parameter force_ssl for the parameter group is not set to 1 or the ApplyStatus parameter is not 'in-sync'."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-rds-sqlserver-encrypted-in-transit-a9ff0d77"

  source {
    owner             = "AWS"
    source_identifier = "RDS_SQLSERVER_ENCRYPTED_IN_TRANSIT"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-rds-storage-encrypted-ecae3a4d" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether storage encryption is enabled for your RDS DB instances."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-rds-storage-encrypted-ecae3a4d"

  scope {
    compliance_resource_types = ["AWS::RDS::DBInstance"]
  }

  source {
    owner             = "AWS"
    source_identifier = "RDS_STORAGE_ENCRYPTED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-redshift-backup-enabled-b0164154" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks that Amazon Redshift automated snapshots are enabled for clusters. The rule is NON_COMPLIANT if the value for automatedSnapshotRetentionPeriod is greater than MaxRetentionPeriod or less than MinRetentionPeriod or the value is 0."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{\"MinRetentionPeriod\":\"7\"}"
  name             = "securityhub-redshift-backup-enabled-b0164154"

  scope {
    compliance_resource_types = ["AWS::Redshift::Cluster"]
  }

  source {
    owner             = "AWS"
    source_identifier = "REDSHIFT_BACKUP_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-redshift-cluster-audit-logging-enabled-f3cc9a66" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether the Amazon Redshift cluster has audit logging enabled."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{\"loggingEnabled\":\"true\"}"
  name             = "securityhub-redshift-cluster-audit-logging-enabled-f3cc9a66"

  scope {
    compliance_resource_types = ["AWS::Redshift::Cluster"]
  }

  source {
    owner = "CUSTOM_LAMBDA"

    source_detail {
      event_source = "aws.config"
      message_type = "ConfigurationItemChangeNotification"
    }

    source_detail {
      event_source = "aws.config"
      message_type = "OversizedConfigurationItemChangeNotification"
    }

    source_identifier = "arn:aws:lambda:us-east-2:464133133330:function:SecurityHubConfigRule"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-redshift-cluster-kms-enabled-eea916ea" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if Amazon Redshift clusters are using a specified AWS Key Management Service (AWS KMS) key for encryption."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-redshift-cluster-kms-enabled-eea916ea"

  scope {
    compliance_resource_types = ["AWS::Redshift::Cluster"]
  }

  source {
    owner             = "AWS"
    source_identifier = "REDSHIFT_CLUSTER_KMS_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-redshift-cluster-maintenancesettings-check-8c70eee5" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether Amazon Redshift clusters have the specified maintenance settings."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{\"allowVersionUpgrade\":\"true\"}"
  name             = "securityhub-redshift-cluster-maintenancesettings-check-8c70eee5"

  scope {
    compliance_resource_types = ["AWS::Redshift::Cluster"]
  }

  source {
    owner             = "AWS"
    source_identifier = "REDSHIFT_CLUSTER_MAINTENANCESETTINGS_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-redshift-cluster-multi-az-enabled-1cb9a082" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if an Amazon Redshift cluster has multiple Availability Zones deployments enabled. This rule is NON_COMPLIANT if Amazon Redshift cluster does not have multiple Availability Zones deployments enabled."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-redshift-cluster-multi-az-enabled-1cb9a082"

  scope {
    compliance_resource_types = ["AWS::Redshift::Cluster"]
  }

  source {
    owner             = "AWS"
    source_identifier = "REDSHIFT_CLUSTER_MULTI_AZ_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-redshift-cluster-public-access-check-25bd3ea7" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether Amazon Redshift clusters are not publicly accessible."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-redshift-cluster-public-access-check-25bd3ea7"

  scope {
    compliance_resource_types = ["AWS::Redshift::Cluster"]
  }

  source {
    owner             = "AWS"
    source_identifier = "REDSHIFT_CLUSTER_PUBLIC_ACCESS_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-redshift-default-admin-check-187b0560" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether a Redshift cluster has changed the Admin username from its default value. This control will fail if the admin username for a Redshift cluster is set to 'awsuser', or if the username does not match the provided parameter(s)."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-redshift-default-admin-check-187b0560"

  scope {
    compliance_resource_types = ["AWS::Redshift::Cluster"]
  }

  source {
    owner             = "AWS"
    source_identifier = "REDSHIFT_DEFAULT_ADMIN_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-redshift-enhanced-vpc-routing-enabled-54fd544f" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether a Redshift cluster has EnhancedVpcRouting enabled."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-redshift-enhanced-vpc-routing-enabled-54fd544f"

  scope {
    compliance_resource_types = ["AWS::Redshift::Cluster"]
  }

  source {
    owner             = "AWS"
    source_identifier = "REDSHIFT_ENHANCED_VPC_ROUTING_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-redshift-require-tls-ssl-b2a15591" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether Amazon Redshift clusters require TLS/SSL encryption to connect to SQL clients. The rule is NON_COMPLIANT if any Amazon Redshift cluster has parameter require_SSL not set to true."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-redshift-require-tls-ssl-b2a15591"

  scope {
    compliance_resource_types = ["AWS::Redshift::Cluster", "AWS::Redshift::ClusterParameterGroup"]
  }

  source {
    owner             = "AWS"
    source_identifier = "REDSHIFT_REQUIRE_TLS_SSL"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-redshift-serverless-default-admin-check-6ade05c8" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if an Amazon Redshift Serverless Namespace has changed the admin username from its default value. The rule is NON_COMPLIANT if the admin username for a Redshift Serverless Namespace is set to 'admin'."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-redshift-serverless-default-admin-check-6ade05c8"

  source {
    owner             = "AWS"
    source_identifier = "REDSHIFT_SERVERLESS_DEFAULT_ADMIN_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-redshift-serverless-publish-logs-to-cloudwatch-8deb96d6" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if Amazon Redshift Serverless Namespace is configured to publish the following logs to Amazon CloudWatch Logs. This rule is NON_COMPLIANT if the Namespace is not configured to publish the following logs to Amazon CloudWatch Logs."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-redshift-serverless-publish-logs-to-cloudwatch-8deb96d6"

  source {
    owner             = "AWS"
    source_identifier = "REDSHIFT_SERVERLESS_PUBLISH_LOGS_TO_CLOUDWATCH"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-redshift-serverless-workgroup-encrypted-in-transit-fcdccb50" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if AWS Redshift Serverless workgroups have the require_ssl config parameter set to true. The rule is NON_COMPLIANT if require_ssl is set to false."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-redshift-serverless-workgroup-encrypted-in-transit-fcdccb50"

  source {
    owner             = "AWS"
    source_identifier = "REDSHIFT_SERVERLESS_WORKGROUP_ENCRYPTED_IN_TRANSIT"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-redshift-serverless-workgroup-no-public-access-b2c41faf" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if Amazon Redshift Serverless workgroups do not allow public access. The rule is NON_COMPLIANT if a workgroup has 'Turn on Public Accessible' enabled."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-redshift-serverless-workgroup-no-public-access-b2c41faf"

  source {
    owner             = "AWS"
    source_identifier = "REDSHIFT_SERVERLESS_WORKGROUP_NO_PUBLIC_ACCESS"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-redshift-serverless-workgroup-routes-within-vpc-e27fb1a7" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if Amazon Redshift Serverless Workgroups does not route the network traffic through a VPC. This rule is NON_COMPLIANT if Workgroups have \"Turn on Enhanced VPC routing\" disabled."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-redshift-serverless-workgroup-routes-within-vpc-e27fb1a7"

  source {
    owner             = "AWS"
    source_identifier = "REDSHIFT_SERVERLESS_WORKGROUP_ROUTES_WITHIN_VPC"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-redshift-unrestricted-port-access-a2cec082" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if security groups associated with an Amazon Redshift cluster have inbound rules that allow unrestricted incoming traffic. The rule is NON_COMPLIANT if there are inbound rules that allow unrestricted incoming traffic to the Redshift cluster port."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-redshift-unrestricted-port-access-a2cec082"

  source {
    owner             = "AWS"
    source_identifier = "REDSHIFT_UNRESTRICTED_PORT_ACCESS"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-restricted-rdp-b68b1b91" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether the incoming RDP traffic is Allowed from 0.0.0.0/0. This rule is compliant when incoming RDP traffic is restricted."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{\"blockedPort1\":\"3389\"}"
  name             = "securityhub-restricted-rdp-b68b1b91"

  scope {
    compliance_resource_types = ["AWS::EC2::SecurityGroup"]
  }

  source {
    owner             = "AWS"
    source_identifier = "RESTRICTED_INCOMING_TRAFFIC"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-restricted-ssh-c735b1c2" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether the incoming SSH traffic for the security groups is accessible. The rule is compliant when the IP addresses of the incoming SSH traffic in the security groups are restricted. This rule applies only to IPv4."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-restricted-ssh-c735b1c2"

  scope {
    compliance_resource_types = ["AWS::EC2::SecurityGroup"]
  }

  source {
    owner             = "AWS"
    source_identifier = "INCOMING_SSH_DISABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-root-account-hardware-mfa-enabled-b2576625" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether users of your AWS account require a hardware multi-factor authentication (MFA) device to sign in with root credentials."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-root-account-hardware-mfa-enabled-b2576625"

  source {
    owner             = "AWS"
    source_identifier = "ROOT_ACCOUNT_HARDWARE_MFA_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-root-account-mfa-enabled-ba010c6d" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether users of your AWS account require a multi-factor authentication (MFA) device to sign in with root credentials."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-root-account-mfa-enabled-ba010c6d"

  source {
    owner             = "AWS"
    source_identifier = "ROOT_ACCOUNT_MFA_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-s3-access-point-public-access-blocks-15a6cb0f" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if Amazon S3 access points have block public access settings enabled. The rule is NON_COMPLIANT if block public access settings are not enabled for S3 access points."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-s3-access-point-public-access-blocks-15a6cb0f"

  scope {
    compliance_resource_types = ["AWS::S3::AccessPoint"]
  }

  source {
    owner             = "AWS"
    source_identifier = "S3_ACCESS_POINT_PUBLIC_ACCESS_BLOCKS"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-s3-account-level-public-access-blocks-periodic-3bfab0a2" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if the required public access block settings are configured from account level."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{\"RestrictPublicBuckets\":\"True\",\"BlockPublicPolicy\":\"True\",\"BlockPublicAcls\":\"True\",\"IgnorePublicAcls\":\"True\"}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-s3-account-level-public-access-blocks-periodic-3bfab0a2"

  source {
    owner             = "AWS"
    source_identifier = "S3_ACCOUNT_LEVEL_PUBLIC_ACCESS_BLOCKS_PERIODIC"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-s3-bucket-acl-prohibited-ed0f0016" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks to ensure that your Amazon S3 buckets does not allow user permissions via access control lists. This control fails if ACLs are configured for user access on S3 Bucket."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-s3-bucket-acl-prohibited-ed0f0016"

  scope {
    compliance_resource_types = ["AWS::S3::Bucket"]
  }

  source {
    owner             = "AWS"
    source_identifier = "S3_BUCKET_ACL_PROHIBITED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-s3-bucket-blacklisted-actions-prohibited-07346bb5" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks that the Amazon Simple Storage Service bucket policy does not allow blacklisted bucket-level and object-level actions on resources in the bucket for principals from other AWS accounts."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{\"blacklistedActionPattern\":\"s3:DeleteBucketPolicy,s3:PutBucketAcl,s3:PutBucketPolicy,s3:PutObjectAcl,s3:PutEncryptionConfiguration\"}"
  name             = "securityhub-s3-bucket-blacklisted-actions-prohibited-07346bb5"

  scope {
    compliance_resource_types = ["AWS::S3::Bucket"]
  }

  source {
    owner             = "AWS"
    source_identifier = "S3_BUCKET_BLACKLISTED_ACTIONS_PROHIBITED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-s3-bucket-level-public-access-prohibited-cc3c177c" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks if Amazon S3 buckets have bucket level public access blocks applied. This control fails if any of the bucket level settings are set to \"false\" public: ignorePublicAcls, blockPublicPolicy, blockPublicAcls, restrictPublicBuckets."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-s3-bucket-level-public-access-prohibited-cc3c177c"

  scope {
    compliance_resource_types = ["AWS::S3::Bucket"]
  }

  source {
    owner             = "AWS"
    source_identifier = "S3_BUCKET_LEVEL_PUBLIC_ACCESS_PROHIBITED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-s3-bucket-logging-enabled-eac8fae6" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks if an Amazon S3 Bucket has server access logging enabled to a chosen target bucket."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-s3-bucket-logging-enabled-eac8fae6"

  scope {
    compliance_resource_types = ["AWS::S3::Bucket"]
  }

  source {
    owner             = "AWS"
    source_identifier = "S3_BUCKET_LOGGING_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-s3-bucket-public-read-prohibited-e4521019" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks to see if S3 buckets are publicly readable."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-s3-bucket-public-read-prohibited-e4521019"

  scope {
    compliance_resource_types = ["AWS::S3::Bucket"]
  }

  source {
    owner             = "AWS"
    source_identifier = "S3_BUCKET_PUBLIC_READ_PROHIBITED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-s3-bucket-public-write-prohibited-04659763" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks to see if S3 buckets allow public write."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-s3-bucket-public-write-prohibited-04659763"

  scope {
    compliance_resource_types = ["AWS::S3::Bucket"]
  }

  source {
    owner             = "AWS"
    source_identifier = "S3_BUCKET_PUBLIC_WRITE_PROHIBITED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-s3-bucket-ssl-requests-only-cc77f15b" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether S3 buckets have policies that require requests to use Secure Socket Layer (SSL)."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-s3-bucket-ssl-requests-only-cc77f15b"

  scope {
    compliance_resource_types = ["AWS::S3::Bucket"]
  }

  source {
    owner             = "AWS"
    source_identifier = "S3_BUCKET_SSL_REQUESTS_ONLY"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-s3-lifecycle-policy-check-7673f1ec" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks if a lifecycle policy is configured for an Amazon S3 bucket. This control fails if the lifecycle policy is not configured for an Amazon S3 bucket."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-s3-lifecycle-policy-check-7673f1ec"

  scope {
    compliance_resource_types = ["AWS::S3::Bucket"]
  }

  source {
    owner             = "AWS"
    source_identifier = "S3_LIFECYCLE_POLICY_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-s3express-dir-bucket-lifecycle-rules-check-9802b1b8" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if lifecycle rules are configured for an Amazon S3 Express directory bucket. The rule is NON_COMPLIANT if there is no active lifecycle configuration rules or the configuration does not match with the parameter values."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-s3express-dir-bucket-lifecycle-rules-check-9802b1b8"

  scope {
    compliance_resource_types = ["AWS::S3Express::DirectoryBucket"]
  }

  source {
    owner             = "AWS"
    source_identifier = "S3EXPRESS_DIR_BUCKET_LIFECYCLE_RULES_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-sagemaker-data-quality-job-encrypt-in-transit-def68be6" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if Amazon SageMaker data quality job definitions have inter-container traffic encryption enabled when the instance count is 2 or greater. The rule is NON_COMPLIANT if NetworkConfig.EnableInterContainerTrafficEncryption is false."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-sagemaker-data-quality-job-encrypt-in-transit-def68be6"

  scope {
    compliance_resource_types = ["AWS::SageMaker::DataQualityJobDefinition"]
  }

  source {
    owner             = "AWS"
    source_identifier = "SAGEMAKER_DATA_QUALITY_JOB_ENCRYPT_IN_TRANSIT"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-sagemaker-data-quality-job-isolation-960c4d61" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if Amazon SageMaker data quality job definitions have network isolation enabled. The rule is NON_COMPLIANT if NetworkConfig.EnableNetworkIsolation is false."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-sagemaker-data-quality-job-isolation-960c4d61"

  scope {
    compliance_resource_types = ["AWS::SageMaker::DataQualityJobDefinition"]
  }

  source {
    owner             = "AWS"
    source_identifier = "SAGEMAKER_DATA_QUALITY_JOB_ISOLATION"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-sagemaker-endpoint-config-prod-instance-count-6e335a87" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if Amazon SageMaker endpoint configurations have production variants `InitialInstanceCount` set to a value greater than 1. The rule is NON_COMPLIANT if production variants `InitialInstanceCount` is equal to 1."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-sagemaker-endpoint-config-prod-instance-count-6e335a87"

  source {
    owner             = "AWS"
    source_identifier = "SAGEMAKER_ENDPOINT_CONFIG_PROD_INSTANCE_COUNT"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-sagemaker-featuregroup-encryption-at-rest-5c12f01f" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if SageMaker feature groups have KMS encryption for OfflineStore. The rule is NON_COMPLIANT if offline store S3 storage does not have customer-managed KMS key encryption."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-sagemaker-featuregroup-encryption-at-rest-5c12f01f"

  scope {
    compliance_resource_types = ["AWS::SageMaker::FeatureGroup"]
  }

  source {
    owner             = "AWS"
    source_identifier = "SAGEMAKER_FEATUREGROUP_ENCRYPTION_AT_REST"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-sagemaker-model-bias-job-encrypt-in-transit-f7089a69" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if Amazon SageMaker model bias job definitions have inter-container traffic encryption enabled when the instance count is 2 or greater. The rule is NON_COMPLIANT if NetworkConfig.EnableInterContainerTrafficEncryption is false."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-sagemaker-model-bias-job-encrypt-in-transit-f7089a69"

  scope {
    compliance_resource_types = ["AWS::SageMaker::ModelBiasJobDefinition"]
  }

  source {
    owner             = "AWS"
    source_identifier = "SAGEMAKER_MODEL_BIAS_JOB_ENCRYPT_IN_TRANSIT"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-sagemaker-model-bias-job-isolation-f359423d" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if Amazon SageMaker model bias job definitions have network isolation enabled. The rule is NON_COMPLIANT if NetworkConfig.EnableNetworkIsolation is set to false."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-sagemaker-model-bias-job-isolation-f359423d"

  scope {
    compliance_resource_types = ["AWS::SageMaker::ModelBiasJobDefinition"]
  }

  source {
    owner             = "AWS"
    source_identifier = "SAGEMAKER_MODEL_BIAS_JOB_ISOLATION"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-sagemaker-model-explainability-job-encrypt-in-transit-1475c74f" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if Amazon SageMaker model explainability job definitions have inter-container traffic encryption enabled when the instance count is 2 or greater. The rule is NON_COMPLIANT if NetworkConfig.EnableInterContainerTrafficEncryption is false."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-sagemaker-model-explainability-job-encrypt-in-transit-1475c74f"

  scope {
    compliance_resource_types = ["AWS::SageMaker::ModelExplainabilityJobDefinition"]
  }

  source {
    owner             = "AWS"
    source_identifier = "SAGEMAKER_MODEL_EXPLAINABILITY_JOB_ENCRYPT_IN_TRANSIT"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-sagemaker-model-isolation-enabled-044251b6" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if SageMaker Model does not allow inbound connection to the resource. The rule is NON_COMPLIANT if SageMaker Model allows inbound connection to the resource."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-sagemaker-model-isolation-enabled-044251b6"

  scope {
    compliance_resource_types = ["AWS::SageMaker::Model"]
  }

  source {
    owner             = "AWS"
    source_identifier = "SAGEMAKER_MODEL_ISOLATION_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-sagemaker-model-multicontainer-private-registry-78ae26a0" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This rule checks if SageMaker models with multi-container inference pipelines pull images from VPC-based private registry. The rule is NON_COMPLIANT if any container configuration does not have ImageConfig or has RepositoryAccessMode set to Platform."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-sagemaker-model-multicontainer-private-registry-78ae26a0"

  scope {
    compliance_resource_types = ["AWS::SageMaker::Model"]
  }

  source {
    owner             = "AWS"
    source_identifier = "SAGEMAKER_MODEL_MULTICONTAINER_PRIVATE_REGISTRY"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-sagemaker-model-private-registry-required-6a6adc2a" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if Amazon SageMaker models that use a PrimaryContainer pull container image from a private Docker registry in a VPC. The rule is NON_COMPLIANT if ImageConfig is missing or RepositoryAccessMode is set to Platform."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-sagemaker-model-private-registry-required-6a6adc2a"

  scope {
    compliance_resource_types = ["AWS::SageMaker::Model"]
  }

  source {
    owner             = "AWS"
    source_identifier = "SAGEMAKER_MODEL_PRIVATE_REGISTRY_REQUIRED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-sagemaker-model-quality-job-encrypt-in-transit-94d03663" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if Amazon SageMaker model quality job definitions have inter-container traffic encryption enabled when the instance count is 2 or greater. The rule is NON_COMPLIANT if configuration.NetworkConfig.EnableInterContainerTrafficEncryption is false."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-sagemaker-model-quality-job-encrypt-in-transit-94d03663"

  scope {
    compliance_resource_types = ["AWS::SageMaker::ModelQualityJobDefinition"]
  }

  source {
    owner             = "AWS"
    source_identifier = "SAGEMAKER_MODEL_QUALITY_JOB_ENCRYPT_IN_TRANSIT"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-sagemaker-monitoring-schedule-isolation-a5fde237" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if Amazon SageMaker monitoring schedules have network isolation enabled. The rule is NON_COMPLIANT if MonitoringScheduleConfig.MonitoringJobDefinition.NetworkConfig.EnableNetworkIsolation is false."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-sagemaker-monitoring-schedule-isolation-a5fde237"

  scope {
    compliance_resource_types = ["AWS::SageMaker::MonitoringSchedule"]
  }

  source {
    owner             = "AWS"
    source_identifier = "SAGEMAKER_MONITORING_SCHEDULE_ISOLATION"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-sagemaker-notebook-instance-inside-vpc-e268de7c" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if an Amazon SageMaker notebook instance is launched within a VPC or within a list of approved subnets. The rule is NON_COMPLIANT if a notebook instance is not launched within a VPC or if its subnet ID is not included in the parameter list."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-sagemaker-notebook-instance-inside-vpc-e268de7c"

  scope {
    compliance_resource_types = ["AWS::SageMaker::NotebookInstance"]
  }

  source {
    owner             = "AWS"
    source_identifier = "SAGEMAKER_NOTEBOOK_INSTANCE_INSIDE_VPC"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-sagemaker-notebook-instance-platform-version-9367aa97" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if a Sagemaker Notebook Instance is configured to use a supported platform identifier version. The rule is NON_COMPLIANT if a Notebook Instance is not using the specified supported platform identifier version as specified in the parameter."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{\"supportedPlatformIdentifierVersions\":\"notebook-al2-v3\"}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-sagemaker-notebook-instance-platform-version-9367aa97"

  source {
    owner             = "AWS"
    source_identifier = "SAGEMAKER_NOTEBOOK_INSTANCE_PLATFORM_VERSION"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-sagemaker-notebook-instance-root-access-check-a1964b70" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if the Amazon SageMaker RootAccess setting is enabled for Amazon SageMaker notebook instances. The rule is NON_COMPLIANT if the RootAccess setting is set to `Enabled` for an Amazon SageMaker notebook instance."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-sagemaker-notebook-instance-root-access-check-a1964b70"

  scope {
    compliance_resource_types = ["AWS::SageMaker::NotebookInstance"]
  }

  source {
    owner             = "AWS"
    source_identifier = "SAGEMAKER_NOTEBOOK_INSTANCE_ROOT_ACCESS_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-sagemaker-notebook-no-direct-internet-access-8da095e4" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether direct internet access is disabled for an Amazon SageMaker notebook instance. The rule is NON_COMPLIANT if Amazon SageMaker notebook instances are internet-enabled."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-sagemaker-notebook-no-direct-internet-access-8da095e4"

  source {
    owner             = "AWS"
    source_identifier = "SAGEMAKER_NOTEBOOK_NO_DIRECT_INTERNET_ACCESS"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-secretsmanager-rotation-enabled-check-04562fae" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether AWS Secrets Manager secret has rotation enabled."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-secretsmanager-rotation-enabled-check-04562fae"

  scope {
    compliance_resource_types = ["AWS::SecretsManager::Secret"]
  }

  source {
    owner             = "AWS"
    source_identifier = "SECRETSMANAGER_ROTATION_ENABLED_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-secretsmanager-scheduled-rotation-success-check-5c14c0c3" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks and verifies whether AWS Secrets Manager secret rotation has rotated successfully as per the rotation schedule. The rule is NON_COMPLIANT if RotationOccurringAsScheduled is false."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-secretsmanager-scheduled-rotation-success-check-5c14c0c3"

  scope {
    compliance_resource_types = ["AWS::SecretsManager::Secret"]
  }

  source {
    owner             = "AWS"
    source_identifier = "SECRETSMANAGER_SCHEDULED_ROTATION_SUCCESS_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-secretsmanager-secret-periodic-rotation-700c02b9" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks if your secrets have rotated at least once within 90 days. "

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-secretsmanager-secret-periodic-rotation-700c02b9"

  source {
    owner             = "AWS"
    source_identifier = "SECRETSMANAGER_SECRET_PERIODIC_ROTATION"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-secretsmanager-secret-unused-51d7bf67" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether your secrets have been accessed within a specified number of days. The default value is 90 days. Secrets that have not been accessed even once within the number days you define, fail this check."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-secretsmanager-secret-unused-51d7bf67"

  source {
    owner             = "AWS"
    source_identifier = "SECRETSMANAGER_SECRET_UNUSED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-security-account-information-provided-b3bb3707" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if customer has provided security contact information within the account contacts. This rule is NON_COMPLIANT if security contact information within the account is not provided."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-security-account-information-provided-b3bb3707"

  source {
    owner             = "AWS"
    source_identifier = "SECURITY_ACCOUNT_INFORMATION_PROVIDED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-service-catalog-shared-within-organization-7fd7119b" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if AWS Service Catalog shares portfolios with an AWS organization when integration is enabled with AWS Organizations."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-service-catalog-shared-within-organization-7fd7119b"

  scope {
    compliance_resource_types = ["AWS::ServiceCatalog::Portfolio"]
  }

  source {
    owner             = "AWS"
    source_identifier = "SERVICE_CATALOG_SHARED_WITHIN_ORGANIZATION"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-service-vpc-endpoint-enabled-f0d393d8" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether Service Endpoint for the service provided in rule parameter is created for each Amazon VPC. The rule returns NON_COMPLIANT if an Amazon VPC doesn't have a VPC endpoint created for the service."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{\"serviceName\":\"ec2\"}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-service-vpc-endpoint-enabled-f0d393d8"

  source {
    owner             = "AWS"
    source_identifier = "SERVICE_VPC_ENDPOINT_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-ses-sending-tls-required-a0038624" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if Amazon Simple Email Service (SES) Configuration Set has TLS encryption enforced for email delivery. The rule is NON_COMPLIANT if the TLS Policy is not set to 'REQUIRE' in the Configuration Set."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-ses-sending-tls-required-a0038624"

  scope {
    compliance_resource_types = ["AWS::SES::ConfigurationSet"]
  }

  source {
    owner             = "AWS"
    source_identifier = "SES_SENDING_TLS_REQUIRED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-sns-topic-no-public-access-05d30033" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if the SNS topic access policy allows public access. The rule is NON_COMPLIANT if the SNS topic access policy allows public access."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-sns-topic-no-public-access-05d30033"

  scope {
    compliance_resource_types = ["AWS::SNS::Topic"]
  }

  source {
    owner             = "AWS"
    source_identifier = "SNS_TOPIC_NO_PUBLIC_ACCESS"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-sqs-queue-encrypted-0cbcf50f" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether Amazon SQS queues are encrypted at rest."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{\"version\":\"1.1\"}"
  name             = "securityhub-sqs-queue-encrypted-0cbcf50f"

  scope {
    compliance_resource_types = ["AWS::SQS::Queue"]
  }

  source {
    owner = "CUSTOM_LAMBDA"

    source_detail {
      event_source = "aws.config"
      message_type = "ConfigurationItemChangeNotification"
    }

    source_detail {
      event_source = "aws.config"
      message_type = "OversizedConfigurationItemChangeNotification"
    }

    source_identifier = "arn:aws:lambda:us-east-2:464133133330:function:SecurityHubConfigRule"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-sqs-queue-no-public-access-966b4028" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if the SQS queue access policy allows public access. The rule is NON_COMPLIANT if the SQS queue access policy allows public access."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-sqs-queue-no-public-access-966b4028"

  scope {
    compliance_resource_types = ["AWS::SQS::Queue"]
  }

  source {
    owner             = "AWS"
    source_identifier = "SQS_QUEUE_NO_PUBLIC_ACCESS"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-ssm-automation-block-public-sharing-115b4b3c" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if AWS Systems Manager Automation has block public sharing enabled. The rule returns NON_COMPLIANT if Systems Manager Automation has block public sharing disabled."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-ssm-automation-block-public-sharing-115b4b3c"

  source {
    owner             = "AWS"
    source_identifier = "SSM_AUTOMATION_BLOCK_PUBLIC_SHARING"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-ssm-automation-logging-enabled-4b35e3ce" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether AWS SSM Automation has CloudWatch logging enabled. The rule returns NON_COMPLIANT if the SSM Automation doesn't have CloudWatch logging enabled."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-ssm-automation-logging-enabled-4b35e3ce"

  source {
    owner             = "AWS"
    source_identifier = "SSM_AUTOMATION_LOGGING_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-ssm-document-not-public-37b387e6" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether AWS Systems Manager documents that the account owns are public. This control fails if SSM documents that have \"Self\" as the owner are public."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-ssm-document-not-public-37b387e6"

  source {
    owner             = "AWS"
    source_identifier = "SSM_DOCUMENT_NOT_PUBLIC"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-step-functions-state-machine-logging-enabled-f5faef65" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if AWS Step Functions machine has logging enabled. The rule is NON_COMPLIANT if a state machine does not have logging enabled or the logging configuration is not at the minimum level provided."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-step-functions-state-machine-logging-enabled-f5faef65"

  scope {
    compliance_resource_types = ["AWS::StepFunctions::StateMachine"]
  }

  source {
    owner             = "AWS"
    source_identifier = "STEP_FUNCTIONS_STATE_MACHINE_LOGGING_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-subnet-auto-assign-public-ip-disabled-727d245d" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if Amazon Virtual Private Cloud (Amazon VPC) subnets are assigned a public IP address. This rule is NON_COMPLIANT if Amazon VPC has subnets that are assigned a public IP address."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-subnet-auto-assign-public-ip-disabled-727d245d"

  scope {
    compliance_resource_types = ["AWS::EC2::Subnet"]
  }

  source {
    owner             = "AWS"
    source_identifier = "SUBNET_AUTO_ASSIGN_PUBLIC_IP_DISABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-transfer-connector-logging-enabled-559a3635" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if AWS Transfer Family Connector publishes logs to Amazon CloudWatch. The rule is NON_COMPLIANT if a Connector does not have a LoggingRole assigned."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-transfer-connector-logging-enabled-559a3635"

  scope {
    compliance_resource_types = ["AWS::Transfer::Connector"]
  }

  source {
    owner             = "AWS"
    source_identifier = "TRANSFER_CONNECTOR_LOGGING_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-transfer-family-server-no-ftp-3812c414" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if a server created with AWS Transfer Family uses FTP for endpoint connection. The rule is NON_COMPLIANT if the server protocol for endpoint connection is FTP-enabled."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-transfer-family-server-no-ftp-3812c414"

  source {
    owner             = "AWS"
    source_identifier = "TRANSFER_FAMILY_SERVER_NO_FTP"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-vpc-default-security-group-closed-bd96644d" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether the default security group for VPC is closed."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-vpc-default-security-group-closed-bd96644d"

  scope {
    compliance_resource_types = ["AWS::EC2::SecurityGroup"]
  }

  source {
    owner             = "AWS"
    source_identifier = "VPC_DEFAULT_SECURITY_GROUP_CLOSED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-vpc-endpoint-enabled-ecr-api-c4b31ad2" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if each service specified in the parameter has an Amazon VPC endpoint. The rule is NON_COMPLIANT if Amazon VPC does not have a VPC endpoint created for each specified service. Optionally, you can specify certain VPCs for the rule to check."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{\"serviceNames\":\"ecr.api\"}"
  maximum_execution_frequency = "TwentyFour_Hours"
  name                        = "securityhub-vpc-endpoint-enabled-ecr-api-c4b31ad2"

  source {
    owner             = "AWS"
    source_identifier = "VPC_ENDPOINT_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-vpc-endpoint-enabled-ecr-dkr-43dae78d" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if each service specified in the parameter has an Amazon VPC endpoint. The rule is NON_COMPLIANT if Amazon VPC does not have a VPC endpoint created for each specified service. Optionally, you can specify certain VPCs for the rule to check."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{\"serviceNames\":\"ecr.dkr\"}"
  maximum_execution_frequency = "TwentyFour_Hours"
  name                        = "securityhub-vpc-endpoint-enabled-ecr-dkr-43dae78d"

  source {
    owner             = "AWS"
    source_identifier = "VPC_ENDPOINT_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-vpc-endpoint-enabled-ssm-03cd5b4c" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if each service specified in the parameter has an Amazon VPC endpoint. The rule is NON_COMPLIANT if Amazon VPC does not have a VPC endpoint created for each specified service. Optionally, you can specify certain VPCs for the rule to check."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{\"serviceNames\":\"ssm\"}"
  maximum_execution_frequency = "TwentyFour_Hours"
  name                        = "securityhub-vpc-endpoint-enabled-ssm-03cd5b4c"

  source {
    owner             = "AWS"
    source_identifier = "VPC_ENDPOINT_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-vpc-endpoint-enabled-ssm-contacts-82daaf5f" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if each service specified in the parameter has an Amazon VPC endpoint. The rule is NON_COMPLIANT if Amazon VPC does not have a VPC endpoint created for each specified service. Optionally, you can specify certain VPCs for the rule to check."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{\"serviceNames\":\"ssm-contacts\"}"
  maximum_execution_frequency = "TwentyFour_Hours"
  name                        = "securityhub-vpc-endpoint-enabled-ssm-contacts-82daaf5f"

  source {
    owner             = "AWS"
    source_identifier = "VPC_ENDPOINT_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-vpc-endpoint-enabled-ssm-incidents-a350b924" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if each service specified in the parameter has an Amazon VPC endpoint. The rule is NON_COMPLIANT if Amazon VPC does not have a VPC endpoint created for each specified service. Optionally, you can specify certain VPCs for the rule to check."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{\"serviceNames\":\"ssm-incidents\"}"
  maximum_execution_frequency = "TwentyFour_Hours"
  name                        = "securityhub-vpc-endpoint-enabled-ssm-incidents-a350b924"

  source {
    owner             = "AWS"
    source_identifier = "VPC_ENDPOINT_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-vpc-flow-logs-enabled-4a14f2f0" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether Amazon Virtual Private Cloud flow logs are found and enabled for Amazon VPC."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters            = "{\"trafficType\":\"REJECT\"}"
  maximum_execution_frequency = "Twelve_Hours"
  name                        = "securityhub-vpc-flow-logs-enabled-4a14f2f0"

  source {
    owner             = "AWS"
    source_identifier = "VPC_FLOW_LOGS_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-vpc-network-acl-unused-check-720293e1" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if there are unused Network Access Control Lists (NACLs). The rule is NON_COMPLIANT if an NACL is not associated with a subnet."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-vpc-network-acl-unused-check-720293e1"

  scope {
    compliance_resource_types = ["AWS::EC2::NetworkAcl"]
  }

  source {
    owner             = "AWS"
    source_identifier = "VPC_NETWORK_ACL_UNUSED_CHECK"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-vpc-sg-open-only-to-authorized-ports-3bc2c5c4" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether the security groups allow unrestricted incoming traffic. The control fails if ports allow unrestricted traffic on ports other than 80 and 443, which are default values for parameter authorizedTcpPorts."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{\"authorizedTcpPorts\":\"80,443\"}"
  name             = "securityhub-vpc-sg-open-only-to-authorized-ports-3bc2c5c4"

  scope {
    compliance_resource_types = ["AWS::EC2::SecurityGroup"]
  }

  source {
    owner             = "AWS"
    source_identifier = "VPC_SG_OPEN_ONLY_TO_AUTHORIZED_PORTS"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-vpc-sg-restricted-common-ports-deeb6d75" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks whether the security groups in use do not allow unrestricted incoming TCP traffic to the specified ports. The rule is NON_COMPLIANT if a security group allows inbound traffic from 0.0.0.0/0 or ::/0 to the specified ports."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{\"blockedPorts\":\"20,21,22,23,25,110,135,143,445,1433,1434,3000,3306,3389,4333,5000,5432,5500,5601,8080,8088,8888,9200,9300\"}"
  name             = "securityhub-vpc-sg-restricted-common-ports-deeb6d75"

  scope {
    compliance_resource_types = ["AWS::EC2::SecurityGroup"]
  }

  source {
    owner             = "AWS"
    source_identifier = "RESTRICTED_INCOMING_TRAFFIC"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-vpc-vpn-2-tunnels-up-cb3fff56" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks that both VPN tunnels provided by AWS Site-to-Site VPN are in UP status. The control fails if one or both tunnels are in DOWN status."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-vpc-vpn-2-tunnels-up-cb3fff56"

  scope {
    compliance_resource_types = ["AWS::EC2::VPNConnection"]
  }

  source {
    owner             = "AWS"
    source_identifier = "VPC_VPN_2_TUNNELS_UP"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-waf-regional-rule-not-empty-b2617a5a" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks if WAF regional rule contains conditions. This control fails if the regional rule does not contain atleast one condition."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-waf-regional-rule-not-empty-b2617a5a"

  scope {
    compliance_resource_types = ["AWS::WAFRegional::Rule"]
  }

  source {
    owner             = "AWS"
    source_identifier = "WAF_REGIONAL_RULE_NOT_EMPTY"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-waf-regional-rulegroup-not-empty-24ff9f69" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks if WAF Regional rule groups contain any rules. This control fails if there are no rules present within a WAF Regional rule group."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-waf-regional-rulegroup-not-empty-24ff9f69"

  scope {
    compliance_resource_types = ["AWS::WAFRegional::RuleGroup"]
  }

  source {
    owner             = "AWS"
    source_identifier = "WAF_REGIONAL_RULEGROUP_NOT_EMPTY"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-waf-regional-webacl-not-empty-49ea1d43" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "This control checks whether WAF regional Web ACL contains any WAF rules or rule groups. This control fails if if there are no WAF rules or rule groups present within a Web ACL."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-waf-regional-webacl-not-empty-49ea1d43"

  scope {
    compliance_resource_types = ["AWS::WAFRegional::WebACL"]
  }

  source {
    owner             = "AWS"
    source_identifier = "WAF_REGIONAL_WEBACL_NOT_EMPTY"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-wafv2-rulegroup-logging-enabled-4d2c92b1" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if Amazon CloudWatch security metrics collection on AWS WAFv2 rule groups is enabled. The rule is NON_COMPLIANT if the 'VisibilityConfig.CloudWatchMetricsEnabled' field is set to false."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-wafv2-rulegroup-logging-enabled-4d2c92b1"

  scope {
    compliance_resource_types = ["AWS::WAFv2::RuleGroup"]
  }

  source {
    owner             = "AWS"
    source_identifier = "WAFV2_RULEGROUP_LOGGING_ENABLED"
  }
}

resource "aws_config_config_rule" "tfer--securityhub-wafv2-webacl-not-empty-83c7410f" {
  depends_on  = ["aws_config_configuration_recorder.tfer--default"]
  description = "Checks if a WAFv2 Web ACL contains any WAF rules or WAF rule groups. This rule is NON_COMPLIANT if a Web ACL does not contain any WAF rules or WAF rule groups."

  evaluation_mode {
    mode = "DETECTIVE"
  }

  input_parameters = "{}"
  name             = "securityhub-wafv2-webacl-not-empty-83c7410f"

  scope {
    compliance_resource_types = ["AWS::WAFv2::WebACL"]
  }

  source {
    owner             = "AWS"
    source_identifier = "WAFV2_WEBACL_NOT_EMPTY"
  }
}
