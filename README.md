tags = {
  ProductName        = "ARIES"
  ProductOwner       = "TBD"
  Team               = "TBD"
  DeptID             = "TBD"
  DataClassification = "Internal"
  BusinessUnit       = "TBD"
  Backup             = "False"
  Deployment         = "aep_demo_ecs"
}


Hi Guru, the deployment ran, and most resources are being created, but two AWS permission restrictions block some parts:

VPC endpoints: an organisation service control policy (p-wm9shb2r) denies ec2:CreateVpcEndpoint in this account. ARIES needs interface endpoints in Esri-Sb_VPC for: bedrock-runtime, bedrock-agent-runtime, bedrock-agentcore.gateway, secretsmanager, ecr.api, ecr.dkr, logs, sts and kms. Could your network team create them, or grant an exception for our deployment?
OpenSearch Serverless: our role (AWS_Sandbox_Developers) isn't allowed to use OpenSearch Serverless (for example aoss:CreateSecurityPolicy, aoss:CreateCollection, aoss:CreateVpcEndpoint). Could you add OpenSearch Serverless permissions to this role, or provide a deployment role that has them?
