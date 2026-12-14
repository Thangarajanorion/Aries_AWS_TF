aws opensearchserverless batch-get-collection --region us-east-2 --names aep-demo-aries-kb --query "collectionDetails[].[id,status,collectionEndpoint]" --output table

aws opensearchserverless list-security-policies --region us-east-2 --type network --query "securityPolicySummaries[].name" --output table
aws opensearchserverless list-access-policies --region us-east-2 --type data --query "accessPolicySummaries[].name" --output table


aws opensearchserverless get-security-policy --region us-east-2 --type network --name <network policy name> --query "securityPolicyDetail.policy" --output json


aws opensearchserverless list-vpc-endpoints --region us-east-2 --query "vpcEndpointSummaries[].[id,name,status]" --output table
aws opensearchserverless batch-get-vpc-endpoint --region us-east-2 --ids <vpce id> --query "vpcEndpointDetails[].[id,vpcId,subnetIds,securityGroupIds]" --output json


aws opensearchserverless get-access-policy --region us-east-2 --type data --name <data policy name> --query "accessPolicyDetail.policy" --output json


aws opensearchserverless create-access-policy --region us-east-2 --type data --name aries-backend-access --description "ARIES ECS backend access" --policy '[{"Rules":[{"ResourceType":"collection","Resource":["collection/aep-demo-aries-kb"],"Permission":["aoss:DescribeCollectionItems","aoss:CreateCollectionItems","aoss:UpdateCollectionItems"]},{"ResourceType":"index","Resource":["index/aep-demo-aries-kb/*"],"Permission":["aoss:DescribeIndex","aoss:CreateIndex","aoss:UpdateIndex","aoss:ReadDocument","aoss:WriteDocument"]}],"Principal":["arn:aws:iam::387340471575:role/aep-demo-aries-ecs-backend-task-role"]}]'





aws opensearchserverless list-access-policies --region us-east-2 --type data --query "accessPolicySummaries[].name" --output table
aws opensearchserverless list-security-policies --region us-east-2 --type network --query "securityPolicySummaries[].name" --output table
