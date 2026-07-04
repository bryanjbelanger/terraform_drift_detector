resource "aws_docdb_cluster_parameter_group" "tfer--default-002E-aurora-postgresql17" {
  description = "Default cluster parameter group for aurora-postgresql17"
  family      = "aurora-postgresql17"
  name        = "default.aurora-postgresql17"
}
