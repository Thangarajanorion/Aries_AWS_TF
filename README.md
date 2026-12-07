xactly:

bash
aws bedrock-agent get-knowledge-base --region us-east-2 --knowledge-base-id JPAYT4GPBD --query knowledgeBase.status --output text

Expected: ACTIVE

Or, without any query (shows everything, so nothing to mistype; look for "status" in the output):

bash
aws bedrock-agent get-knowledge-base --region us-east-2 --knowledge-base-id JPAYT4GPBD

$K
