OpenSearch Serverless: missing permissions on our role

Error: creating OpenSearch Serverless Security Policy (aep-demo-aries-enc)
AccessDeniedException: ... is not authorized to perform: aoss:CreateSecurityPolicy on resource:
aoss:collection/aep-demo-aries-kb because no identity-based policy allows the aoss:CreateSecurityPolicy action

Error: creating OpenSearch Serverless Access Policy (aep-demo-aries-data)
AccessDeniedException: ... is not authorized to perform: aoss:CreateAccessPolicy on resource:
aoss:collection/aep-demo-aries-kb because no identity-based policy allows the aoss:CreateAccessPolicy action

Error: creating OpenSearch Serverless VPC Endpoint (aep-demo-aries-aoss-vpce)
AccessDeniedException: ... is not authorized to perform: aoss:CreateVpcEndpoint
because no identity-based policy allows the aoss:CreateVpcEndpoint action
------------------------------------
2. Bedrock AgentCore: missing permissions on our role
Error: creating Bedrock AgentCore Gateway (aep-demo-aries-gateway)
AccessDeniedException: ... is not authorized to perform: bedrock-agentcore:CreateGateway on resource:
arn:aws:bedrock-agentcore:us-east-2:387340471575:gateway/* because no identity-based policy allows
the bedrock-agentcore:CreateGateway action

------------------------
3. VPC endpoints: denied by an organisation SCP
Error: creating EC2 VPC Endpoint (com.amazonaws.us-east-2.bedrock-runtime)
UnauthorizedOperation: ... is not authorized to perform: ec2:CreateVpcEndpoint on resource:
arn:aws:ec2:us-east-2:387340471575:vpc-endpoint/* with an explicit deny in a service control policy:
arn:aws:organizations::082532381139:policy/o-ni34verpfc/service_control_policy/p-wm9shb2r

------------------

