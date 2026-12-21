 # module.iam.aws_iam_role_policy.backend_s3 will be updated in-place
  ~ resource "aws_iam_role_policy" "backend_s3" {
        id          = "aep-demo-aries-ecs-backend-task-role:aep-demo-aries-backend-s3"
        name        = "aep-demo-aries-backend-s3"
      ~ policy      = jsonencode(
          ~ {
              ~ Statement = [
                    # (1 unchanged element hidden)
                    {
                        Action   = [
                            "s3:GetObject",
                            "s3:PutObject",
                            "s3:DeleteObject",
                            "s3:AbortMultipartUpload",
                            "s3:ListMultipartUploadParts",
                        ]
                        Effect   = "Allow"
                        Resource = [
                            "arn:aws:s3:::aep-demo-aries-knowledge-bucket/*",
                            "arn:aws:s3:::aep-demo-aries-incidents-bucket/*",
                        ]
                        Sid      = "ReadWriteAriesObjects"
                    },
                  + {
                      + Action   = [
                          + "s3:ListBucket",
                          + "s3:GetBucketLocation",
                          + "s3:GetObject",
                        ]
                      + Effect   = "Allow"
                      + Resource = [
                          + "arn:aws:s3:::aep-demo-aries-cost-export",
                          + "arn:aws:s3:::aep-demo-aries-cost-export/*",
                        ]
                      + Sid      = "ReadCostExport"
                    },
                    {
                        Action   = [
                            "s3:ListAllMyBuckets",
                        ]
                        Effect   = "Allow"
                        Resource = "*"
                        Sid      = "ListAllBucketNames"
                    },
                ]
                # (1 unchanged attribute hidden)
            }
        )
        # (2 unchanged attributes hidden)
    }

Plan: 4 to add, 1 to change, 0 to destroy.

Changes to Outputs:
  + cost_export_bucket        = "aep-demo-aries-cost-export"
╷
│ Warning: Resource targeting is in effect
│
│ You are creating a plan with the -target option, which means that the result of this plan may not represent all of
│ the changes requested by the current configuration.
│
│ The -target option is not for routine use, and is provided only for exceptional situations such as recovering from
│ errors or mistakes, or when Terraform specifically suggests to use it as part of an error message.
╵

───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────

Saved the plan to: cost.tfplan

To perform exactly these actions, run the following command to apply:
    terraform apply "cost.tfplan"

C:\terraform\aries-terraform-aep-pgsql\environments\dev>terraform show -no-color cost.tfplan | findstr /c:"will be" /c:"must be replaced" /c:"Plan:"
  # aws_s3_bucket.cost_export will be created
  # aws_s3_bucket_ownership_controls.cost_export will be created
  # aws_s3_bucket_policy.cost_export will be created
  # aws_s3_bucket_server_side_encryption_configuration.cost_export will be created
  # module.iam.aws_iam_role_policy.backend_s3 will be updated in-place
Plan: 4 to add, 1 to change, 0 to destroy.

C:\terraform\aries-terraform-aep-pgsql\e
