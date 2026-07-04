resource "aws_s3_bucket" "tfer--codepipeline-us-east-2-4333da3d837b-4bd9-8755-43ef8ae57275" {
  bucket        = "codepipeline-us-east-2-4333da3d837b-4bd9-8755-43ef8ae57275"
  force_destroy = "false"

  grant {
    id          = "5c98a56867186c0a647b4aaf1a77a1eb53e29d5318858425f233bdd8e5222b36"
    permissions = ["FULL_CONTROL"]
    type        = "CanonicalUser"
  }

  object_lock_enabled = "false"

  policy = <<POLICY
{
  "Id": "SSEAndSSLPolicy",
  "Statement": [
    {
      "Action": "s3:PutObject",
      "Condition": {
        "StringNotEquals": {
          "s3:x-amz-server-side-encryption": "aws:kms"
        }
      },
      "Effect": "Deny",
      "Principal": "*",
      "Resource": "arn:aws:s3:::codepipeline-us-east-2-4333da3d837b-4bd9-8755-43ef8ae57275/*",
      "Sid": "DenyUnEncryptedObjectUploads"
    },
    {
      "Action": "s3:*",
      "Condition": {
        "Bool": {
          "aws:SecureTransport": "false"
        }
      },
      "Effect": "Deny",
      "Principal": "*",
      "Resource": "arn:aws:s3:::codepipeline-us-east-2-4333da3d837b-4bd9-8755-43ef8ae57275/*",
      "Sid": "DenyInsecureConnections"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  request_payer = "BucketOwner"

  server_side_encryption_configuration {
    rule {
      apply_server_side_encryption_by_default {
        sse_algorithm = "AES256"
      }

      bucket_key_enabled = "false"
    }
  }

  versioning {
    enabled    = "false"
    mfa_delete = "false"
  }
}
