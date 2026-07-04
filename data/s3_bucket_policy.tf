resource "aws_s3_bucket_policy" "tfer--codepipeline-us-east-2-4333da3d837b-4bd9-8755-43ef8ae57275" {
  bucket = "codepipeline-us-east-2-4333da3d837b-4bd9-8755-43ef8ae57275"
  policy = "{\"Id\":\"SSEAndSSLPolicy\",\"Statement\":[{\"Action\":\"s3:PutObject\",\"Condition\":{\"StringNotEquals\":{\"s3:x-amz-server-side-encryption\":\"aws:kms\"}},\"Effect\":\"Deny\",\"Principal\":\"*\",\"Resource\":\"arn:aws:s3:::codepipeline-us-east-2-4333da3d837b-4bd9-8755-43ef8ae57275/*\",\"Sid\":\"DenyUnEncryptedObjectUploads\"},{\"Action\":\"s3:*\",\"Condition\":{\"Bool\":{\"aws:SecureTransport\":\"false\"}},\"Effect\":\"Deny\",\"Principal\":\"*\",\"Resource\":\"arn:aws:s3:::codepipeline-us-east-2-4333da3d837b-4bd9-8755-43ef8ae57275/*\",\"Sid\":\"DenyInsecureConnections\"}],\"Version\":\"2012-10-17\"}"
}
