
provider "aws" {
  region = "ap-southeast-2"
}

resource "aws_s3_bucket" "assets" {
  bucket = "bootcamp-106360388194-assets"
  tags = {
    Project   = "AWS-Lab4"
    ManagedBy = "Terraform"
    owner     = "awais"
    env       = "lab"
  }
}

resource "aws_s3_bucket_public_access_block" "assets" {
  bucket = aws_s3_bucket.assets.id

  block_public_acls       = true
  ignore_public_acls      = true
  block_public_policy     = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_versioning" "assets" {
  bucket = aws_s3_bucket.assets.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "assets" {
  bucket = aws_s3_bucket.assets.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}
