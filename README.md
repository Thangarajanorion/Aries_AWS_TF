1. Which role calls Titan Text Embeddings (amazon.titan-embed-text-v2:0)?

Bedrock Knowledge Base service role: the role you created for Knowledge Base JPAYT4GPBD. It calls Titan when documents are ingested and when user questions are converted to vectors for search. Could you add its name? (aws bedrock-agent get-knowledge-base --region us-east-2 --knowledge-base-id JPAYT4GPBD --query "knowledgeBase.roleArn")
ARIES backend ECS task role: arn:aws:iam::387340471575:role/aep-demo-aries-ecs-backend-task-role. It needs bedrock:InvokeModel on the Titan model only, in case the application embeds queries directly. I'm confirming this with the dev team.

2. Where are the embeddings stored?

In the OpenSearch Serverless vector collection in AEP's AWS account: arn:aws:aoss:us-east-2:387340471575:collection/0r09ws8b3k6na7y663cj (the vector index you created for the KB; 1024 dimensions).
The source documents stay in the ARIES S3 bucket (the KB data source).
Everything stays inside AEP's AWS account in us-east-2. Titan runs in Amazon Bedrock in the same region, and no data leaves AWS.
