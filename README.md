
Apply complete! Resources: 7 added, 2 changed, 0 destroyed.

Outputs:

agentcore_gateway_role_arn = "arn:aws:iam::387340471575:role/aep-demo-aries-agentcore-gateway-role"
agentcore_gateway_url = "https://aep-demo-aries-gateway-huy6rdqygn.gateway.bedrock-agentcore.us-east-2.amazonaws.com/mcp"
alb_dns_name = "internal-aep-demo-aries-alb-386754273.us-east-2.elb.amazonaws.com"
bedrock_guardrail_id = "xbfqacxps4mk"
bedrock_guardrail_version = "1"
bedrock_kb_id = "JPAYT4GPBD"
bedrock_kb_role_arn = "arn:aws:iam::387340471575:role/aep-demo-aries-bedrock-kb-role"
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

C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws ecs list-services --region us-east-2 --cluster aep-demo-aries-cluster --output table
-------------------------------------------------------------------------------------------------
|                                         ListServices                                          |
+-----------------------------------------------------------------------------------------------+
||                                         serviceArns                                         ||
|+---------------------------------------------------------------------------------------------+|
||  arn:aws:ecs:us-east-2:387340471575:service/aep-demo-aries-cluster/aep-demo-aries-frontend  ||
||  arn:aws:ecs:us-east-2:387340471575:service/aep-demo-aries-cluster/aep-demo-aries-backend   ||
|+---------------------------------------------------------------------------------------------+|


C:\terraform\aries-terraform-aep-pgsql\environments\dev>ws ecs describe-services --region us-east-2 --cluster aep-demo-aries-cluster --services aep-demo-aries-backend aep-demo-aries-frontend --query "services[].[serviceName,status,runningCount,desiredCount]" --output table
'ws' is not recognized as an internal or external command,
operable program or batch file.

C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws ecs describe-services --region us-east-2 --cluster aep-demo-aries-cluster --services aep-demo-aries-backend aep-demo-aries-frontend --query "services[].[serviceName,status,runningCount,desiredCount]" --output table
-------------------------------------------------
|               DescribeServices                |
+--------------------------+---------+----+-----+
|  aep-demo-aries-backend  |  ACTIVE |  0 |  1  |
|  aep-demo-aries-frontend |  ACTIVE |  1 |  1  |
+--------------------------+---------+----+-----+


C:\terraform\aries-terraform-aep-pgsql\environments\dev>for /f %t in ('aws ecs list-tasks --region us-east-2 --cluster aep-demo-aries-cluster --service-name aep-demo-aries-backend --desired-status STOPPED --query "taskArns[0]" --output text') do aws ecs describe-tasks --region us-east-2 --cluster aep-demo-aries-cluster --tasks %t --query "tasks[0].[stoppedReason,containers[0].reason,containers[0].exitCode]" --output text

C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws ecs describe-tasks --region us-east-2 --cluster aep-demo-aries-cluster --tasks arn:aws:ecs:us-east-2:387340471575:task/aep-demo-aries-cluster/05961ff30e9b46fab32210096a15d261 --query "tasks[0].[stoppedReason,containers[0].reason,containers[0].exitCode]" --output text
ResourceInitializationError: unable to pull secrets or registry auth: execution resource retrieval failed: unable to retrieve secret from asm: service call has been retried 1 time(s): failed to fetch secret arn:aws:secretsmanager:us-east-2:387340471575:secret:aep-demo-aries-backend-secrets-YsKZkD from secrets manager: operation error Secrets Manager: GetSecretValue, https response error StatusCode: 400, RequestID: 3fa38bab-6df6-4241-bf38-3c22be8e1cc6, ResourceNotFoundException: Secrets Manager can't find the specified secret value for staging label: AWSCURRENT  None    None


C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws logs describe-log-groups --region us-east-2 --log-group-name-prefix /ecs/aep-demo-aries --query "logGroups[].logGroupName" --output table
----------------------------------
|        DescribeLogGroups       |
+--------------------------------+
|  /ecs/aep-demo-aries-backend   |
|  /ecs/aep-demo-aries-frontend  |
+--------------------------------+


C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws logs tail /ecs/aep-demo-aries-backend --region us-east-2 --since 30m

C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws logs tail /ecs/aep-demo-aries-backend --region us-east-2 --since 30m

C:\terraform\aries-terraform-aep-pgsql\environments\dev>findstr /n "backend_secret_keys" C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf
26:  backend_secret_keys = [
136:        for key in local.backend_secret_keys : {

C:\terraform\aries-terraform-aep-pgsql\environments\dev>curl -s -o NUL -m 10 -w "%{http_code}" https://aries.cloud.aep.com/
200
C:\terraform\aries-terraform-aep-pgsql\envir
