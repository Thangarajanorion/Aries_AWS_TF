or inbound):

cmd
aws ec2 describe-subnets --region us-east-2 --subnet-ids subnet-0ead5c457a155d8c1 subnet-07c2722ae346deedc subnet-00b91cc1c13e3e4f9 --query "Subnets[].[SubnetId,CidrBlock,AvailabilityZone]" --output table

2. Current ALB IPs (for reference only):

cmd
nslookup aries.cloud.aep.com

3. ALB security group: which on-prem ranges are allowed in:

cmd
aws elbv2 describe-load-balancers --region us-east-2 --names aep-demo-aries-alb --query "LoadBalancers[].SecurityGroups" --output text

We
