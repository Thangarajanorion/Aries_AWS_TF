Hi Guru,

To deploy ARIES with Terraform, our deployment role (AWS_Sandbox_Developers) needs permissions for the following AWS services in account 387340471575 (us-east-2). Could you please add them to the role, or create a dedicated ARIES deployment permission set?

#	AWS service	IAM prefix	Used for
1	IAM	iam:	Create the ARIES roles, policies and OIDC provider, and iam:PassRole to ECS, Lambda, Bedrock, Scheduler and OpenSearch Ingestion
2	EC2	ec2:	Security groups and rules (and read access to the VPC, subnets and route tables)
3	Elastic Load Balancing	elasticloadbalancing:	Internal load balancer, target groups, listeners
4	ECS	ecs:	Cluster, task definitions, services
5	ECR	ecr:	Container image repositories
6	RDS	rds:	PostgreSQL database and subnet group
7	Secrets Manager	secretsmanager:	Application secrets and the database password
8	KMS	kms:	Use of AWS-managed encryption keys (DescribeKey, CreateGrant)
9	S3	s3:	Knowledge and incident buckets
10	CloudWatch Logs	logs:	Log groups
11	Lambda	lambda:	Scheduled job and tool functions
12	EventBridge Scheduler	scheduler:	Schedules for the scheduled jobs
13	OpenSearch Serverless	aoss:	Search collection and its policies (currently denied)
14	Amazon Bedrock	bedrock:	Agent, knowledge base, guardrail, model use
15	Bedrock AgentCore	bedrock-agentcore:	AI tool gateway
16	ACM	acm:	Read the aries.cloud.aep.com certificate
17	Route 53	route53:	DNS record in the cloud.aep.com zone

Separately, VPC endpoints: ec2:CreateVpcEndpoint is denied by the organisation SCP (p-wm9shb2r). ARIES needs interface endpoints in Esri-Sb_VPC for bedrock-runtime, bedrock-agent-runtime, bedrock-agentcore.gateway, secretsmanager, ecr.api, ecr.dkr, logs, sts and kms, plus an OpenSearch Serverless VPC endpoint. Could your network team create them, or grant an exception for this deployment?

Tags: please also share the values for ProductOwner, Team, DeptID and BusinessUnit.

Thanks,
Christy
