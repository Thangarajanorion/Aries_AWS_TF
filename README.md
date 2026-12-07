e only new lines are the four marked):

hcl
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

  lifecycle {                     # <-- new
    ignore_changes = [policy]     # <-- new
  }                               # <-- new
}

(Don't type the # <-- new comments; they're only to show you the new lines. The last } is the existing line 172.)

Check, then continue:

cmd
terraform validate
terraform untaint aws_route53_record.app
terraform plan -var-file=aep.tfvars -target=module.ecs -out=ecs.tfplan
terraform show -no-color ecs.tfplan | findstr /c:"will be created" /c:"will be updated" /c:"must be replaced" /c:"will be destroyed"

Expected: the ECS resources "will be created", and no aoss policy update, "must be replaced" or "will be destroyed". Then:

cmd
terraform apply ecs.tfplan

Also noticed in this file: line 22 attaches the AWS-managed AmazonECSTaskExecutionRolePolicy, the sam
