C:\terraform\aries-terraform-aep-pgsql\modules>powershell -command "Get-Content iam\main.tf | Select-Object -Skip 94 -First 30"
}

########################################
# ðŸ“¦ S3 Access Policy (shared)
########################################
resource "aws_iam_policy" "s3_access_policy" {
  name = "${var.name_prefix}-s3-access-policy"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Action = [
        "s3:*"
      ]
      Resource = "*"
    }]
  })
}

########################################
# ðŸ”— Attach S3 policy to backend role
########################################
resource "aws_iam_role_policy_attachment" "backend_s3_attach" {
  role       = aws_iam_role.ecs_backend_task_role.name
  policy_arn = aws_iam_policy.s3_access_policy.arn
}

########################################
# ðŸ”— Attach S3 policy to frontend role

C:\terraform\aries-terraform-aep-pgsql\module
