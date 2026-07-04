resource "aws_config_configuration_recorder" "tfer--default" {
  name = "default"

  recording_group {
    all_supported                 = "false"
    include_global_resource_types = "false"

    recording_strategy {
      use_only = "INCLUSION_BY_RESOURCE_TYPES"
    }

    resource_types = ["AWS::S3::Bucket"]
  }

  recording_mode {
    recording_frequency = "CONTINUOUS"
  }

  role_arn = "arn:aws:iam::680135733856:role/aws-service-role/config.amazonaws.com/AWSServiceRoleForConfig"
}
