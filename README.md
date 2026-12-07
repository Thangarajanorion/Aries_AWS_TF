A. Knowledge base (section 6, steps 1–3)

1. Allow Bedrock to reach the private collection:

bash
aws opensearchserverless update-security-policy --region us-east-2 --name aep-demo-aries-net --type network --policy-version $(aws opensearchserverless get-security-policy --region us-east-2 --name aep-demo-aries-net --type network --query securityPolicyDetail.policyVersion --output text) --policy '[{"Rules":[{"ResourceType":"collection","Resource":["collection/aep-demo-aries-kb"]},{"ResourceType":"dashboard","Resource":["collection/aep-demo-aries-kb"]}],"AllowFromPublic":false,"SourceVPCEs":["vpce-038b1b8c2b1fb17b4"],"SourceServices":["bedrock.amazonaws.com"]}]'

2. Create the knowledge base (wait a minute after step 1):

bash
KBID=$(aws bedrock-agent create-knowledge-base --region us-east-2 --name aep-demo-aries-kb --role-arn arn:aws:iam::387340471575:role/aep-demo-aries-bedrock-kb-role --knowledge-base-configuration '{"type":"VECTOR","vectorKnowledgeBaseConfiguration":{"embeddingModelArn":"arn:aws:bedrock:us-east-2::foundation-model/amazon.titan-embed-text-v2:0"}}' --storage-configuration '{"type":"OPENSEARCH_SERVERLESS","opensearchServerlessConfiguration":{"collectionArn":"arn:aws:aoss:us-east-2:387340471575:collection/0r09ws8b3k6na7y663cj","vectorIndexName":"aep-demo-aries-kb-idx","fieldMapping":{"vectorField":"embedding","textField":"text","metadataField":"metadata"}}}' --tags ProductName=ARIES,Deployment=aep_demo_ecs --query knowledgeBase.knowledgeBaseId --output text); echo "Knowledge base ID: $KBID"

Check (until ACTIVE):

bash
aws bedrock-agent get-knowledge-base --region us-east-2 --knowledge-base-id $KBID --query knowledgeBase.status --output text

3. Add the S3 data source:

bash
DSID=$(aws bedrock-agent create-data-source --region us-east-2 --knowledge-base-id $KBID --name aep-demo-aries-s3-datasource --data-source-configuration '{"type":"S3","s3Configuration":{"bucketArn":"arn:aws:s3:::aep-demo-aries-knowledge-bucket"}}' --vector-ingestion-configuration '{"chunkingConfiguration":{"chunkingStrategy":"FIXED_SIZE","fixedSizeChunkingConfiguration":{"maxTokens":512,"overlapPercentage":20}}}' --query dataSource.dataSourceId --output text); echo "Data source ID: $DSID"
B. AgentCore Gateway (section 7)

1. Create the gateway:

bash
GW=$(aws bedrock-agentcore-control create-gateway --region us-east-2 --name aep-demo-aries-gateway --description "ARIES tools gateway (aep-demo)" --role-arn arn:aws:iam::387340471575:role/aep-demo-aries-agentcore-gateway-role --protocol-type MCP --authorizer-type AWS_IAM --tags ProductName=ARIES,Deployment=aep_demo_ecs --query gatewayId --output text); echo "Gateway ID: $GW"

Check (until READY), and note the URL and ARN:

bash
aws bedrock-agentcore-control get-gateway --region us-east-2 --gateway-identifier $GW --query "{status:status,url:gatewayUrl,arn:gatewayArn}" --output table

2. Add the incident-tools target:

bash
aws bedrock-agentcore-control create-gateway-target --region us-east-2 --gateway-identifier $GW --name incident-tools --description "Look up approved ARIES incidents" --target-configuration '{"mcp":{"lambda":{"lambdaArn":"arn:aws:lambda:us-east-2:387340471575:function:aep-demo-aries-incident-tools","toolSchema":{"s3":{"uri":"s3://aep-demo-aries-incidents-bucket/gateway-tools/incident-tools.json"}}}}}' --credential-provider-configurations '[{"credentialProviderType":"GATEWAY_IAM_ROLE"}]' --query "{id:targetId,status:status}" --output table

3. Allow the ARIES backend to call the gateway:

bash
GWARN=$(aws bedrock-agentcore-control get-gateway --region us-east-2 --gateway-identifier $GW --query gatewayArn --output text); aws iam put-role-policy --role-name aep-demo-aries-ecs-backend-task-role --policy-name invoke-agentcore-gateway --policy-document "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Effect\":\"Allow\",\"Action\":\"bedrock-agentcore:InvokeGateway\",\"Resource\":\"$GWARN\"}]}" && echo "Policy added"

If anything fails, send me the error (for the
