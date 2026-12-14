aws opensearchserverless batch-get-vpc-endpoint --region us-east-2 --ids vpce-038b1b8c2b1fb17b4 vpce-0ee8f7d4a41162c00 --query "vpcEndpointDetails[].[id,vpcId,createdDate,join(',',subnetIds),join(',',securityGroupIds)]" --output table


VER=$(aws opensearchserverless get-security-policy --region us-east-2 --type network --name aep-demo-aries-net --query "securityPolicyDetail.policyVersion" --output text)

aws opensearchserverless update-security-policy --region us-east-2 --type network --name aep-demo-aries-net --policy-version "$VER" --policy '[{"AllowFromPublic":false,"SourceVPCEs":["vpce-038b1b8c2b1fb17b4","vpce-0ee8f7d4a41162c00"],"SourceServices":["bedrock.amazonaws.com"],"Rules":[{"Resource":["collection/aep-demo-aries-kb"],"ResourceType":"collection"},{"Resource":["collection/aep-demo-aries-kb"],"ResourceType":"dashboard"}]}]'
