aws bedrock-agentcore-control get-gateway --region us-east-2 --gateway-identifier $GW --query "{id:gatewayId,status:status,url:gatewayUrl,arn:gatewayArn}" --output table
