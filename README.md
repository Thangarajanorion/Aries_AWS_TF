#	Service name	Endpoint type	Used by ARIES for
1	com.amazonaws.us-east-2.bedrock-runtime	Interface	Calling the AI models (Claude Sonnet), with guardrails
2	com.amazonaws.us-east-2.bedrock-agent-runtime	Interface	Knowledge base search, and the Bedrock agent
3	com.amazonaws.us-east-2.bedrock-agentcore.gateway	Interface	The AgentCore Gateway service (AI tools)
4	com.amazonaws.us-east-2.secretsmanager	Interface	Reading application secrets and the database password
5	com.amazonaws.us-east-2.ecr.api	Interface	Container image metadata (ECS image pulls)
6	com.amazonaws.us-east-2.ecr.dkr	Interface	Container image pulls
7	com.amazonaws.us-east-2.logs	Interface	Sending application logs to CloudWatch
8	com.amazonaws.us-east-2.sts	Interface	Temporary credentials for the ARIES roles
9	com.amazonaws.us-east-2.kms	Interface	Encryption and decryption (secrets, database)
–	com.amazonaws.us-east-2.s3	Gateway	Image layers and S3 buckets: already exists
