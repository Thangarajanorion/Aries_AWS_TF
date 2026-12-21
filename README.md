terraform apply osi.tfplan


aws opensearchserverless create-access-policy --region us-east-2 --type data --name aries-osi-pipeline --description "ARIES OSI pipelines write access" --policy '[{"Rules":[{"ResourceType":"collection","Resource":["collection/aep-demo-aries-kb"],"Permission":["aoss:DescribeCollectionItems","aoss:CreateCollectionItems","aoss:UpdateCollectionItems"]},{"ResourceType":"index","Resource":["index/aep-demo-aries-kb/*"],"Permission":["aoss:CreateIndex","aoss:UpdateIndex","aoss:DescribeIndex","aoss:ReadDocument","aoss:WriteDocument"]}],"Principal":["<osi_pipeline_role_arn>"]}]'


aws osis stop-pipeline --pipeline-name aep-demo-aries-knowledge --region us-east-2
aws osis stop-pipeline --pipeline-name aep-demo-aries-incidents --region us-east-2
