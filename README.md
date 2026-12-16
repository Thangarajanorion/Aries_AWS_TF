
C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws s3 ls --region us-east-2 | findstr aries
2026-12-02 05:30:17 aep-demo-aries-incidents-bucket
2026-12-02 05:30:17 aep-demo-aries-knowledge-bucket
2026-11-24 17:30:17 aep-demo-aries-tfstate-387340471575

C:\terraform\aries-terraform-aep-pgsql\environments\dev>cd C:\terraform\aries-terraform-aep-pgsql\modules\iam

C:\terraform\aries-terraform-aep-pgsql\modules\iam>type main.tf
########################################
# 👷 ECS Execution Role
########################################
resource "aws_iam_role" "ecs_execution_role" {
  permissions_boundary = var.permissions_boundary_arn
  name                 = "${var.name_prefix}-ecs-execution-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "ecs-tasks.amazonaws.com"
      }
      Action = "sts:AssumeRole"
    }]
  })
}

resource "aws_iam_role_policy_attachment" "ecs_execution_policy" {
  role       = aws_iam_role.ecs_execution_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy"
}

# Lets ECS read the backend secret and inject it into the container.
resource "aws_iam_role_policy" "ecs_execution_secrets" {
  name = "read-backend-secrets"
  role = aws_iam_role.ecs_execution_role.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect   = "Allow"
      Action   = "secretsmanager:GetSecretValue"
      Resource = var.backend_secret_arn
    }]
  })
}

########################################
# 🚀 ECS Backend Task Role
########################################
resource "aws_iam_role" "ecs_backend_task_role" {
  permissions_boundary = var.permissions_boundary_arn
  name                 = "${var.name_prefix}-ecs-backend-task-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "ecs-tasks.amazonaws.com"
      }
      Action = "sts:AssumeRole"
    }]
  })
}

########################################
# 🎯 ECS Frontend Task Role
########################################
resource "aws_iam_role" "ecs_frontend_task_role" {
  permissions_boundary = var.permissions_boundary_arn
  name                 = "${var.name_prefix}-ecs-frontend-task-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "ecs-tasks.amazonaws.com"
      }
      Action = "sts:AssumeRole"
    }]
  })
}

########################################
# 🧠 Bedrock / Knowledge Base Role
########################################
resource "aws_iam_role" "bedrock_kb_role" {
  permissions_boundary = var.permissions_boundary_arn
  name                 = "${var.name_prefix}-bedrock-kb-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "bedrock.amazonaws.com"
      }
      Action = "sts:AssumeRole"
    }]
  })
}

########################################
# 📦 S3 Access Policy (shared)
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
# 🔗 Attach S3 policy to backend role
########################################
resource "aws_iam_role_policy_attachment" "backend_s3_attach" {
  role       = aws_iam_role.ecs_backend_task_role.name
  policy_arn = aws_iam_policy.s3_access_policy.arn
}

########################################
# 🔗 Attach S3 policy to frontend role
########################################
resource "aws_iam_role_policy_attachment" "frontend_s3_attach" {
  role       = aws_iam_role.ecs_frontend_task_role.name
  policy_arn = aws_iam_policy.s3_access_policy.arn
}

########################################
# 🔍 OpenSearch Access Policy (basic)
########################################
resource "aws_iam_policy" "opensearch_access_policy" {
  name = "${var.name_prefix}-opensearch-policy"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Action = [
        "es:*"
      ]
      Resource = "*"
    }]
  })
}

resource "aws_iam_role_policy_attachment" "backend_opensearch_attach" {
  role       = aws_iam_role.ecs_backend_task_role.name
  policy_arn = aws_iam_policy.opensearch_access_policy.arn
}
########################################
# ✅ OpenSearch Serverless Access Policy
# Added for serverless — aoss:APIAccessAll
# replaces es:* for serverless collections
########################################
resource "aws_iam_policy" "aoss_access_policy" {
  name = "${var.name_prefix}-aoss-access-policy"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Action = [
        "aoss:APIAccessAll",
        "aoss:DashboardsAccessAll"
      ]
      Resource = coalesce(var.opensearch_collection_arn, "arn:aws:aoss:${var.aws_region}:${var.aws_account_id}:collection/*")
    }]
  })
 lifecycle {
    ignore_changes = [policy]
  }
}


resource "aws_iam_role_policy_attachment" "backend_aoss_attach" {
  role       = aws_iam_role.ecs_backend_task_role.name
  policy_arn = aws_iam_policy.aoss_access_policy.arn
}

C:\terraform\aries-terraform-aep-pgsql\modules\iam>findstr /n /i "bucket" variables.tf

C:\terraform\aries-terraform-aep-pgsql\modules\iam>cd ..\..\environments\dev

C:\terraform\aries-terraform-aep-pgsql\environments\dev>findstr /n /i "bucket" main.tf aep.tfvars
main.tf:119:  manage_bucket_public_access_block = var.manage_bucket_public_access_block
main.tf:328:  kb_s3_bucket_arn             = module.s3.knowledge_bucket_arn
main.tf:398:  incidents_bucket_arn = module.s3.incidents_bucket_arn
main.tf:431:      bucket           = module.s3.incidents_bucket_name
main.tf:437:      bucket           = module.s3.knowledge_bucket_name
main.tf:498:  incidents_bucket_name = module.s3.incidents_bucket_name
main.tf:499:  incidents_bucket_arn  = module.s3.incidents_bucket_arn
aep.tfvars:73:# S3 public access is blocked at the account level; bucket-level changes are denied (SCP p-fwm6jhgn)
aep.tfvars:74:manage_bucket_public_access_block = false
aep.tfvars:101:# Bedrock knowledge base aep-demo-aries-kb (data source HCF1MPRFOX, bucket aep-demo-aries-knowledge-bucket)

C:\terraform\aries-terraform-aep-pgsql\environments\de
