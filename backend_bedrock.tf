aws opensearchserverless get-security-policy --region us-east-2 --type network --name aep-demo-aries-net --query "securityPolicyDetail.policy" --output json


aws opensearchserverless list-vpc-endpoints --region us-east-2 --query "vpcEndpointSummaries[].[id,name,status]" --output table

