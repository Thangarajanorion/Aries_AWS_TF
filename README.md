dir "%USERPROFILE%\Downloads\backend_s3*"


copy /Y "%USERPROFILE%\Downloads\backend_s3 (1).tf" C:\terraform\aries-terraform-aep-pgsql\modules\iam\backend_s3.tf


notepad C:\terraform\aries-terraform-aep-pgsql\modules\iam\backend_s3.tf


########################################
# ECS Backend Task Role - S3 access (least privilege)
# Replaces the broad shared policy (s3:* on all buckets).
# The backend may only use the two ARIES buckets.
# The frontend task role gets no S3 access (it does not use S3).
########################################

locals {
  aries_bucket_names = [
    "${var.name_prefix}-knowledge-bucket",
    "${var.name_prefix}-incidents-bucket",
  ]
}

resource "aws_iam_role_policy" "backend_s3" {
  name = "${var.name_prefix}-backend-s3"
  role = aws_iam_role.ecs_backend_task_role.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid      = "ListAriesBuckets"
        Effect   = "Allow"
        Action   = ["s3:ListBucket", "s3:GetBucketLocation", "s3:ListBucketMultipartUploads"]
        Resource = [for b in local.aries_bucket_names : "arn:aws:s3:::${b}"]
      },
      {
        Sid    = "ReadWriteAriesObjects"
        Effect = "Allow"
        Action = [
          "s3:GetObject",
          "s3:PutObject",
          "s3:DeleteObject",
          "s3:AbortMultipartUpload",
          "s3:ListMultipartUploadParts"
        ]
        Resource = [for b in local.aries_bucket_names : "arn:aws:s3:::${b}/*"]
      },
      {
        Sid      = "ListAllBucketNames"
        Effect   = "Allow"
        Action   = ["s3:ListAllMyBuckets"]
        Resource = "*"
      }
    ]
  })
}



dir C:\terraform\aries-terraform-aep-pgsql\modules\iam\backend_s3.tf


cd C:\terraform\aries-terraform-aep-pgsql\environments\dev
del iam.tfplan
terraform validate
terraform plan -var-file=aep.tfvars -target=module.iam -out=iam.tfplan
terraform show -no-color iam.tfplan | findstr /c:"will be" /c:"must be replaced" /c:"Plan:"

