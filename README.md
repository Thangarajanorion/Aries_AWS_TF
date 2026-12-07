
orm change (not a command)

Give your VS Code assistant the "optional services" prompt (OpenSearch, knowledge base, guardrail, AgentCore Gateway as existing, no Bedrock agent, plus the Route 53 record). Bring the updated files and the new aep.tfvars into this folder.

2. Plan and apply
cmd
terraform init -backend-config=backend-aep.hcl -reconfigure
terraform validate
terraform plan -var-file=aep.tfvars -out=aep.tfplan
terraform show -no-color aep.tfplan | findstr /c:"will be created" /c:"will be destroyed" /c:"must be replaced"

Check: no "destroyed"/"replaced" lines; the ECS cluster and services and the Route 53 record are "created"; nothing for OpenSearch, the knowledge base, the guardrail, the gateway or a Bedrock agent. Then:

cmd
terraform apply aep.tfplan
terraform output

Save the outputs (load balancer DNS name, RDS endpoint, and so on).

3. Check the ECS services
cmd
aws ecs list-clusters --region us-east-2 --query "clusterArns" --output table
aws ecs describe-services --region us-east-2 --cluster <cluster name> --services <service name> --query "services[].[serviceName,status,runningCount,desiredCount]" --output table

If runningCount stays 0, see why the tasks stopped:

cmd
aws ecs list-tasks --region us-east-2 --cluster <cluster name> --desired-status STOPPED --query "taskArns[0]" --output text
aws ecs describe-tasks --region us-east-2 --cluster <cluster name> --tasks <task ARN> --query "tasks[0].[stoppedReason,containers[0].reason]" --output text

(Tasks may keep stopping until step 4 is done; that's expected.)

4. Fill the backend secret

a. Get the database details:

cmd
aws rds describe-db-instances --region us-east-2 --query "DBInstances[?starts_with(DBInstanceIdentifier,'aep-demo-aries')].[Endpoint.Address,MasterUserSecret.SecretArn]" --output table

b. The secret's expected keys are listed in your code (local.backend_secret_keys in modules\ecs\main.tf):

cmd
findstr /n "backend_secret_keys" ..\..\modules\ecs\main.tf

c. Create the JSON (in Notepad, backend-secrets.json) with those keys: the database URLs built from the RDS endpoint and its password (the master password is in the secret from step a), the Entra values (tenant 15f3c881-…, client 833e92de-…, and the client secret from AEP), and the ServiceNow details. Ask your dev team for the exact format of each value.

d. Upload it, then delete the local file:

cmd
aws secretsmanager put-secret-value --region us-east-2 --secret-id aep-demo-aries-backend-secrets --secret-string file://backend-secrets.json
del backend-secrets.json

e. Restart the backend, so it reads the new secret:

cmd
aws ecs update-service --region us-east-2 --cluster <cluster name> --service <backend service name> --force-new-deployment
5. Check DNS and the site
cmd
nslookup aries.cloud.aep.com
curl -s -o NUL -m 10 -w "%{http_code}" https://aries.cloud.aep.com/

Expected: a 10.203.0.x address, and an HTTP code like 200 or 302 (not 000).

6. Knowledge base sync (once documents are in the bucket)
cmd
aws bedrock-agent start-ingestion-job --region us-east-2 --knowledge-base-id JPAYT4GPBD --data-source-id HCF1MPRFOX --query "ingestionJob.[ingestionJobId,status]" --output table
7. Remaining items (not commands)
The OpenSearch Ingestion pipelines (aep-demo-aries-incidents, aep-demo-aries-knowledge): configuration from the dev team, created by Guru
The first sign-in test: open https://aries.cloud.aep.com from the AEP network, and sign in with the App.Admin test user

terraform show -no-color aep.tfplan > plan.txt
findstr /c:"will be destroyed" /c:"must be replaced" plan.txt
findstr /c:"aws_ecs_service" /c:"aws_ecs_cluster" /c:"aws_route53_record" plan.txt
findstr /c:"aws_opensearchserverless" /c:"aws_bedrockagent_agent" /c:"aws_bedrockagent_knowledge_base" /c:"aws_bedrock_guardrail" /c:"aws_bedrockagentcore_gateway" plan.txt
