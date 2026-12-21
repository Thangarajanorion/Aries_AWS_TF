########################################
# ECS Backend Task Role - S3 access (least privilege)
# Replaces the broad shared policy (s3:* on all buckets).
# The backend may only use the two ARIES buckets:
#   - <name_prefix>-knowledge-bucket  (pending/approved/archive documents)
#   - <name_prefix>-incidents-bucket  (incident data)
# Plus read-only access to <name_prefix>-cost-export (OpsCost cost data).
# The Terraform state bucket and all other buckets in the account are excluded.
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
        # OpsCost: read-only access to the AWS cost export (FOCUS) bucket
        Sid    = "ReadCostExport"
        Effect = "Allow"
        Action = ["s3:ListBucket", "s3:GetBucketLocation", "s3:GetObject"]
        Resource = [
          "arn:aws:s3:::${var.name_prefix}-cost-export",
          "arn:aws:s3:::${var.name_prefix}-cost-export/*"
        ]
      },
      {
        # Bucket picker in the ARIES Knowledge Management screen (names only, no data)
        Sid      = "ListAllBucketNames"
        Effect   = "Allow"
        Action   = ["s3:ListAllMyBuckets"]
        Resource = "*"
      }
    ]
  })
}
