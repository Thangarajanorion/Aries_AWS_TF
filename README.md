nection for Incidents, then run (cmd):

cmd
aws logs tail /ecs/aep-demo-aries-backend --region us-east-2 --since 5m --format short --filter-pattern "?opensearch ?OpenSearch ?aoss ?403 ?Forbidden ?AuthorizationException ?permission"

      {
        Sid      = "TitanEmbeddings"
        Effect   = "Allow"
        Action   = ["bedrock:InvokeModel"]
        Resource = "arn:aws:bedrock:${var.aws_region}::foundation-model/amazon.titan-embed-text-v2:0"
      },


      cd C:\terraform\aries-terraform-aep-pgsql\environments\dev
terraform plan -var-file=aep.tfvars -target=module.iam -out=iam.tfplan
