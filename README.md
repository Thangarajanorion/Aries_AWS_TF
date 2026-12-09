dy created. Get the exact role names first, so the reply is accurate.

1. Knowledge Base role and storage details:

cmd
aws bedrock-agent get-knowledge-base --region us-east-2 --knowledge-base-id JPAYT4GPBD --query "knowledgeBase.[roleArn,knowledgeBaseConfiguration.vectorKnowledgeBaseConfiguration.embeddingModelArn,storageConfiguration.opensearchServerlessConfiguration.[collectionArn,vectorIndexName]]" --output json

2. The ARIES backend's role (ECS task role):

cmd
aws ecs describe-task-definition --region us-east-2 --task-definition aep-demo-aries-backend --query "taskDefinition.taskRoleArn" --output text
Reply to Guru (
