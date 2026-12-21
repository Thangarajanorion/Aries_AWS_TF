aws opensearchserverless create-access-policy --region us-east-2 --type data --name aries-osi-pipeline --description "ARIES OSI pipelines write access" --policy '[{"Rules":[{"ResourceType":"collection","Resource":["collection/aep-demo-aries-kb"],"Permission":["aoss:DescribeCollectionItems","aoss:CreateCollectionItems","aoss:UpdateCollectionItems"]},{"ResourceType":"index","Resource":["index/aep-demo-aries-kb/*"],"Permission":["aoss:CreateIndex","aoss:UpdateIndex","aoss:DescribeIndex","aoss:ReadDocument","aoss:WriteDocument"]}],"Principal":["arn:aws:iam::387340471575:role/aep-demo-aries-osi-pipeline"]}]'


aws osis stop-pipeline --pipeline-name aep-demo-aries-knowledge --region us-east-2
aws osis stop-pipeline --pipeline-name aep-demo-aries-incidents --region us-east-2
