########################################
# OpsCost - AWS cost export bucket
# AWS Data Exports (FOCUS 1.0, Parquet, daily) writes the cost data here:
#   s3://aep-demo-aries-cost-export/report/aries-cost-usage-export/data/...
# The export itself is created in Billing and Cost Management -> Data Exports
# (needs bcm-data-exports permissions). The ARIES backend only reads it
# (see modules/iam/backend_s3.tf).
########################################

data "aws_caller_identity" "cost_export" {}

locals {
  cost_export_bucket = "aep-demo-aries-cost-export"
  cost_export_acct   = data.aws_caller_identity.cost_export.account_id
}

resource "aws_s3_bucket" "cost_export" {
  bucket = local.cost_export_bucket
  tags   = var.tags
}

resource "aws_s3_bucket_ownership_controls" "cost_export" {
  bucket = aws_s3_bucket.cost_export.id
  rule {
    object_ownership = "BucketOwnerEnforced"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "cost_export" {
  bucket = aws_s3_bucket.cost_export.id
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

# Lets AWS Data Exports (and legacy CUR) write the export files into the bucket,
# only for exports defined in this account.
resource "aws_s3_bucket_policy" "cost_export" {
  bucket = aws_s3_bucket.cost_export.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "EnableAWSDataExportsToWriteToS3AndCheckPolicy"
        Effect = "Allow"
        Principal = {
          Service = ["bcm-data-exports.amazonaws.com", "billingreports.amazonaws.com"]
        }
        Action = ["s3:PutObject", "s3:GetBucketPolicy"]
        Resource = [
          aws_s3_bucket.cost_export.arn,
          "${aws_s3_bucket.cost_export.arn}/*"
        ]
        Condition = {
          StringEquals = {
            "aws:SourceAccount" = local.cost_export_acct
          }
          ArnLike = {
            "aws:SourceArn" = [
              "arn:aws:cur:us-east-1:${local.cost_export_acct}:definition/*",
              "arn:aws:bcm-data-exports:us-east-1:${local.cost_export_acct}:export/*"
            ]
          }
        }
      },
      {
        # AEP standard: only principals in AEP's AWS Organization may change the policy or ACLs
        Sid       = "BlockOutsidePolicyEdits"
        Effect    = "Deny"
        Principal = "*"
        Action = [
          "s3:DeleteBucketPolicy",
          "s3:PutBucketAcl",
          "s3:PutObjectAcl",
          "s3:PutBucketPolicy",
          "s3:PutEncryptionConfiguration"
        ]
        Resource = [
          aws_s3_bucket.cost_export.arn,
          "${aws_s3_bucket.cost_export.arn}/*"
        ]
        Condition = {
          StringNotEquals = {
            "aws:PrincipalOrgID" = "o-ni34verpfc"
          }
        }
      },
      {
        # AEP standard: HTTPS only
        Sid       = "DenyInsecureConnections"
        Effect    = "Deny"
        Principal = "*"
        Action    = "s3:*"
        Resource = [
          aws_s3_bucket.cost_export.arn,
          "${aws_s3_bucket.cost_export.arn}/*"
        ]
        Condition = {
          Bool = {
            "aws:SecureTransport" = "false"
          }
        }
      }
    ]
  })

  depends_on = [aws_s3_bucket_ownership_controls.cost_export]
}

output "cost_export_bucket" {
  value = aws_s3_bucket.cost_export.bucket
}
