resource "aws_codecommit_repository" "tfer--ring-project" {
  kms_key_id      = "arn:aws:kms:us-east-2:680135733856:key/9edf763b-c1c1-421d-8efa-c94835eafec3"
  repository_name = "ring-project"
}
