ow initialise, validate and plan here:

cmd
terraform init -backend-config=backend-aep.hcl -reconfigure
terraform validate
terraform plan -var-file=aep.tfvars -out=aep.tfplan

Then the three checks:

cmd
terraform show -no-color aep.tfplan > plan.txt
findstr /c:"will be destroyed" /c:"must be replaced" plan.txt
findstr /c:"aws_opensearchserverless" /c:"aws_bedrockagent_agent" /c:"aws_bedrock_guardrail" /c:"aws_bedrockagentcore_gateway" plan.txt
findstr /c:"aws_ecs_service" /c:"aws_ecs_cluster" /c:"aws_route53_record" plan.txt
Check	Expected
Des
