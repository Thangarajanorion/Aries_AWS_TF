$ aws opensearchserverless batch-get-vpc-endpoint --region us-east-2 --ids vpce-038b1b8c2b1fb17b4 vpce-0ee8f7d4a41162c00 --query "vpcEndpointDetails[].[id,vpcId,createdDate,join(',',subnetIds),join(',',securityGroupIds)]" --output table
 
aws: [ERROR]: In function join(), invalid type for value: None, expected one of: ['array-string'], received: "null"
 
