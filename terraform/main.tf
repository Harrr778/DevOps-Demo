provider "aws" {
  region = "us-east-1"
}

resource "aws_s3_bucket" "devops_demo_bucket" {
  bucket = "devops-demo-bucket-${random_id.bucket_id.hex}"
  acl    = "private"
}

resource "random_id" "bucket_id" {
  byte_length = 4
}

output "bucket_name" {
  value = aws_s3_bucket.devops_demo_bucket.bucket
}

