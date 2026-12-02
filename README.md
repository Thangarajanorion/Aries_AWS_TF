#	Service name	Used by ARIES for
1	com.amazonaws.us-east-2.bedrock-runtime	Calling the AI models (Claude Sonnet), with guardrails
2	com.amazonaws.us-east-2.bedrock-agent-runtime	Knowledge base search, and the Bedrock agent
3	com.amazonaws.us-east-2.bedrock-agentcore.gateway	The AgentCore Gateway (AI tools)
4	com.amazonaws.us-east-2.secretsmanager	Reading application secrets and the database password
5	com.amazonaws.us-east-2.ecr.api	Container image metadata (ECS image pulls)
6	com.amazonaws.us-east-2.ecr.dkr	Container image pulls
7	com.amazonaws.us-east-2.logs	Sending application logs to CloudWatch
8	com.amazonaws.us-east-2.sts	Temporary credentials for the ARIES roles
9	com.amazonaws.us-east-2.kms	Encryption and decryption (secrets, database)
