module.retention.aws_lambda_function.retention: Still creating... [05m10s elapsed]
╷
│ Error: waiting for Route 53 Record (Z07331021PJL72XPRQ45K_aries.cloud.aep.com_A) synchronize: operation error Route 53: GetChange, https response error StatusCode: 403, RequestID: da2c96e7-3415-42f2-8a41-d2669802be73, api error AccessDenied: User: arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform: route53:GetChange on resource: arn:aws:route53:::change/C08333731F4A4V5VEMDA3 because no identity-based policy allows the route53:GetChange action
│
│   with aws_route53_record.app,
│   on route53.tf line 8, in resource "aws_route53_record" "app":
│    8: resource "aws_route53_record" "app" {
│
╵
╷
│ Error: updating IAM Policy (arn:aws:iam::387340471575:policy/aep-demo-aries-aoss-access-policy): operation error IAM: CreatePolicyVersion, https response error StatusCode: 403, RequestID: acbcd996-2aa4-4216-ae8b-26cb918ff07e, api error AccessDenied: User: arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform: iam:CreatePolicyVersion on resource: policy arn:aws:iam::387340471575:policy/aep-demo-aries-aoss-access-policy because no identity-based policy allows the iam:CreatePolicyVersion action. Go to https://us-east-1.console.aws.amazon.com/iam/home?region=us-east-1#/authorization-details/bhy044ginjpn4kmu9fik2ezel for complete details, or call the GetRequestAuthorizationDetails API with the following authorization id: bhy044ginjpn4kmu9fik2ezel
│
│   with module.iam.aws_iam_policy.aoss_access_policy,
│   on ..\..\modules\iam\main.tf line 158, in resource "aws_iam_policy" "aoss_access_policy":
│  158: resource "aws_iam_policy" "aoss_access_policy" {
│
╵
╷
│ Error: attaching IAM Policy (arn:aws:iam::aws:policy/service-role/AWSLambdaVPCAccessExecutionRole) to IAM Role (aep-demo-aries-retention-lambda-role): operation error IAM: AttachRolePolicy, https response error StatusCode: 403, RequestID: 8a3fa1e8-e873-4432-8812-e53475e96865, api error AccessDenied: User: arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform: iam:AttachRolePolicy on resource: role aep-demo-aries-retention-lambda-role with an explicit deny in a permissions boundary: arn:aws:iam::387340471575:policy/AEPCloudBoundary. Go to https://us-east-1.console.aws.amazon.com/iam/home?region=us-east-1#/authorization-details/d8vw4cmi8ijyhwmrvzpeb79a8 for complete details, or call the GetRequestAuthorizationDetails API with the following authorization id: d8vw4cmi8ijyhwmrvzpeb79a8
│
│   with module.retention.aws_iam_role_policy_attachment.retention_vpc,
│   on ..\..\modules\retention\main.tf line 84, in resource "aws_iam_role_policy_attachment" "retention_vpc":
│   84: resource "aws_iam_role_policy_attachment" "retention_vpc" {
│
╵
╷
│ Error: creating Lambda Function (aep-demo-aries-aoss-retention): operation error Lambda: CreateFunction, https response error StatusCode: 400, RequestID: f2690d9c-f1ab-473c-b6eb-e4f9bf0ebdb1, InvalidParameterValueException: The provided execution role does not have permissions to call CreateNetworkInterface on EC2
│
│   with module.retention.aws_lambda_function.retention,
│   on ..\..\modules\retention\main.tf line 187, in resource "aws_lambda_function" "retention":
│  187: resource "aws_lambda_function" "retention" {
│
╵

C:\terraform\aries-terraform-aep-pgsq
