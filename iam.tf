
resource "aws_iam_role_policy" "lab4_presigned_upload" {
  name = "s3-lab4-presigned-upload"
  role = "bootcamp-ec2-app"

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Sid      = "AllowPresignedUploads"
        Effect   = "Allow"
        Action   = "s3:PutObject"
        Resource = "${aws_s3_bucket.assets.arn}/uploads/*"

        Condition = {
          Bool = {
            "aws:SecureTransport" = "true"
          }
        }
      }
    ]
  })
}
