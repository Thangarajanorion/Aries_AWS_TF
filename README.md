C:\Users\s409387>aws bedrock-agent get-knowledge-base --region us-east-2 --knowledge-base-id JPAYT4GPBD --query "knowledgeBase.[roleArn,knowledgeBaseConfiguration.vectorKnowledgeBaseConfiguration.embeddingModelArn,storageConfiguration.opensearchServerlessConfiguration.[collectionArn,vectorIndexName]]" --output json

aws: [ERROR]: An error occurred (AccessDeniedException) when calling the GetKnowledgeBase operation: User: arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform: bedrock:GetKnowledgeBase on resource: arn:aws:bedrock:us-east-2:387340471575:knowledge-base/JPAYT4GPBD because no identity-based policy allows the bedrock:GetKnowledgeBase action

C:\Users\s409387>aws ecs describe-task-definition --region us-east-2 --task-definition aep-demo-aries-backend --query "taskDefinition.taskRoleArn" --output text
arn:aws:iam::387340471575:role/aep-demo-aries-ecs-backend-task-role


C:\Users\s409387>
