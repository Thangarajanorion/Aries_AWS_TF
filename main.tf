Apply complete! Resources: 4 added, 1 changed, 0 destroyed.

Outputs:

agentcore_gateway_role_arn = "arn:aws:iam::387340471575:role/aep-demo-aries-agentcore-gateway-role"
agentcore_gateway_url = "https://aep-demo-aries-gateway-huy6rdqygn.gateway.bedrock-agentcore.us-east-2.amazonaws.com/mcp"
alb_dns_name = "internal-aep-demo-aries-alb-386754273.us-east-2.elb.amazonaws.com"
bedrock_guardrail_id = "xbfqacxps4mk"
bedrock_guardrail_version = "1"
bedrock_kb_id = "JPAYT4GPBD"
bedrock_kb_role_arn = "arn:aws:iam::387340471575:role/aep-demo-aries-bedrock-kb-role"
cost_export_bucket = "aep-demo-aries-cost-export"
db_endpoint = "aep-demo-aries-db.casy8urznjvo.us-east-2.rds.amazonaws.com"
db_master_user_secret_arn = "arn:aws:secretsmanager:us-east-2:387340471575:secret:rds!db-e25937a3-6892-4e10-9ad1-4f991acd832d-12uVmY"
ecs_backend_task_role_arn = "arn:aws:iam::387340471575:role/aep-demo-aries-ecs-backend-task-role"
incident_retention_summary = "Incidents retention is DISABLED"
incident_tools_lambda_arn = "arn:aws:lambda:us-east-2:387340471575:function:aep-demo-aries-incident-tools"
incident_tools_schema_s3_uri = "s3://aep-demo-aries-incidents-bucket/gateway-tools/incident-tools.json"
opensearch_endpoint = "https://0r09ws8b3k6na7y663cj.us-east-2.aoss.amazonaws.com"
opensearch_retention_status = "OpenSearch retention: index='aries-incidents-idx' field='ticket_creation_date.keyword' older_than=90d | dry_run=TRUE (nothing will be deleted) | schedule=DISABLED"
retention_lambda_name = "aep-demo-aries-aoss-retention"
retention_lambda_role_arn = "arn:aws:iam::387340471575:role/aep-demo-aries-retention-lambda-role"
retention_log_group = "/aws/lambda/aep-demo-aries-aoss-retention"
retention_manual_invoke = "aws lambda invoke --function-name aep-demo-aries-aoss-retention --region us-east-2 /tmp/out.json && cat /tmp/out.json"
vpc_endpoint_ids = {}
vpc_id = "vpc-0bee26f8fe1b724b8"

C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws s3api get-bucket-policy --bucket aep-demo-aries-cost-export --query Policy --output text
{"Version":"2012-10-17","Statement":[{"Sid":"AllowAwsDataExportsDelivery","Effect":"Allow","Principal":{"Service":["bcm-data-exports.amazonaws.com","billingreports.amazonaws.com"]},"Action":["s3:PutObject","s3:GetBucketPolicy"],"Resource":["arn:aws:s3:::aep-demo-aries-cost-export","arn:aws:s3:::aep-demo-aries-cost-export/*"],"Condition":{"StringLike":{"aws:SourceAccount":"387340471575","aws:SourceArn":["arn:aws:cur:us-east-1:387340471575:definition/*","arn:aws:bcm-data-exports:us-east-1:387340471575:export/*"]}}}]}


C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws s3api get-bucket-tagging --bucket aep-demo-aries-cost-export --query "TagSet[].[Key,Value]" --output table
----------------------------------------
|           GetBucketTagging           |
+---------------------+----------------+
|  ProductOwner       |  Mark Ritchey  |
|  ProductName        |  ARIES         |
|  BusinessUnit       |  Infra         |
|  Backup             |  False         |
|  DataClassification |  Internal      |
|  Deployment         |  aep_demo_ecs  |
|  Team               |  DevOps        |
|  DeptID             |  Infra         |
+---------------------+----------------+


C:\terraform\aries-terraform-
