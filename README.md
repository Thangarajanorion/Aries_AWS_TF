aws logs tail /ecs/aep-demo-aries-backend --region us-east-2 --since 3m --format short --filter-pattern "?bedrock ?Bedrock ?knowledge ?AccessDenied ?Timeout ?timed ?agent-runtime ?WARNING ?ERROR"

aws ec2 describe-vpc-endpoints --region us-east-2 --filters Name=vpc-id,Values=vpc-0bee26f8fe1b724b8 --query "VpcEndpoints[].[ServiceName,State]" --output table
