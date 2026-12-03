aws sts get-caller-identity --query Arn --output text

nslookup 0r09ws8b3k6na7y663cj.us-east-2.aoss.amazonaws.com

aws opensearchserverless get-security-policy --name aep-demo-aries-net --type network --query "securityPolicyDetail.policy"


aws opensearchserverless update-security-policy --name aep-demo-aries-net --type network --policy-version $(aws opensearchserverless get-security-policy --name aep-demo-aries-net --type network --query securityPolicyDetail.policyVersion --output text) --policy '[{"Rules":[{"ResourceType":"collection","Resource":["collection/aep-demo-aries-kb"]},{"ResourceType":"dashboard","Resource":["collection/aep-demo-aries-kb"]}],"AllowFromPublic":true}]'
