(two endpoints, both ACTIVE):

bash
aws opensearchserverless list-vpc-endpoints --region us-east-2 --query "vpcEndpointSummaries[].[id,status]" --output table

2. Delete the duplicate (the older one, which has no security group):

bash
aws opensearchserverless delete-vpc-endpoint --region us-east-2 --id vpce-0ee8f7d4a41162c00

3. Wait until it's gone. Run this every minute or two; it usually takes about 5 minutes:

bash
aws opensearchserverless list-vpc-endpoints --region us-east-2 --query "vpcEndpointSummaries[].[id,status]" --output table

✅ Only vpce-038b1b8c2b1fb17b4 should be left, ACTIVE.

4. Remove it from the network policy:

bash
VER=$(aws opensearchserverless get-security-policy --region us-east-2 --type network --name aep-demo-aries-net --query "securityPolicyDetail.policyVersion" --output text)

aws opensearchserverless update-security-policy --region us-east-2 --type network --name aep-demo-aries-net --policy-version "$VER" --policy '[{"AllowFromPublic":false,"SourceVPCEs":["vpce-038b1b8c2b1fb17b4"],"SourceServices":["bedrock.amazonaws.com"],"Rules":[{"Resource":["collection/aep-demo-aries-kb"],"ResourceType":"collection"},{"Resource":["collection/aep-demo-aries-kb"],"ResourceType":"dashboard"}]}]' --query "securityPolicyDetail.policy[0].SourceVPCEs"

$ aws opensearchserverless list-vpc-endpoints --region us-east-2 --query "vpcEndpointSummaries[].[id,status]" --output table
--------------------------------------
|          ListVpcEndpoints          |
+-------------------------+----------+
|  vpce-038b1b8c2b1fb17b4 |  ACTIVE  |
|  vpce-0ee8f7d4a41162c00 |  ACTIVE  |
+-------------------------+----------+
