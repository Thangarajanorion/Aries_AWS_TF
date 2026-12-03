Hi Guru,

S3: yes, we're already reusing it. Our Terraform doesn't create a new S3 endpoint (create_s3_gateway_endpoint = false), and the Esri subnets' route table already uses the existing gateway endpoint (vpce-0e27de5b7e888940b / esri-sb-use2-s3-gw).

ECR, CloudWatch and KMS: yes, we can use them without endpoints. We tested connectivity from the AEP network, and all the AWS services ARIES needs in us-east-2 are reachable (ECR API and registry, CloudWatch Logs, KMS, Secrets Manager, STS, Bedrock and AgentCore), through the same Transit Gateway / on-prem path the ARIES subnets use. So we'll use them as is, with no additional VPC endpoints. We'll confirm once the first ECS tasks start, since they pull images from ECR and send logs to CloudWatch.


create_s3_gateway_endpoint = false
