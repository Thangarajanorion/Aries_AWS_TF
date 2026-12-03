aws opensearchserverless update-access-policy --name aep-demo-aries-data --type data --policy-version $(aws opensearchserverless get-access-policy --name aep-demo-aries-data --type data --query accessPolicyDetail.policyVersion --output text) --policy '[{"Rules":[{"ResourceType":"collection","Resource":["collection/aep-demo-aries-kb"],"Permission":["aoss:CreateCollectionItems","aoss:DeleteCollectionItems","aoss:UpdateCollectionItems","aoss:DescribeCollectionItems"]},{"ResourceType":"index","Resource":["index/aep-demo-aries-kb/*"],"Permission":["aoss:CreateIndex","aoss:DeleteIndex","aoss:UpdateIndex","aoss:DescribeIndex","aoss:ReadDocument","aoss:WriteDocument"]}],"Principal":["arn:aws:iam::387340471575:role/aep-demo-aries-ecs-backend-task-role","arn:aws:iam::387340471575:role/aep-demo-aries-bedrock-kb-role","arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com","arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_CloudEngineer_72a5b17dc7efa95f/s350143@corp.aepsc.com"]}]'


python3 create_index.py


python3 -c "import socket; print(socket.gethostbyname_ex('0r09ws8b3k6na7y663cj.us-east-2.aoss.amazonaws.com'))"
