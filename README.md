aws ec2 describe-subnets --region us-east-2 --subnet-ids subnet-0ead5c457a155d8c1 subnet-07c2722ae346deedc subnet-00b91cc1c13e3e4f9 --query "Subnets[].[SubnetId,CidrBlock,AvailabilityZone]" --output table
---------------------------------------------------------------
|                       DescribeSubnets                       |
+---------------------------+-------------------+-------------+
|  subnet-00b91cc1c13e3e4f9 |  10.203.0.128/26  |  us-east-2c |
|  subnet-07c2722ae346deedc |  10.203.0.64/26   |  us-east-2b |
|  subnet-0ead5c457a155d8c1 |  10.203.0.0/26    |  us-east-2a |
+---------------------------+-------------------+-------------+


C:\Users\s409387>nslookup aries.cloud.aep.com
Server:  dns1-anycast.aepsc.com
Address:  10.1.10.1

Non-authoritative answer:
Name:    aries.cloud.aep.com
Addresses:  10.203.0.74
          10.203.0.56
          10.203.0.154


C:\Users\s409387>aws elbv2 describe-load-balancers --region us-east-2 --names aep-demo-aries-alb --query "LoadBalancers[].SecurityGroups" --output text
sg-0b7c067cc80aca7cd


C:\Users\s409387>
