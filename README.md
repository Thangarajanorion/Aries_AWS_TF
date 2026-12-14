C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws iam set-default-policy-version --policy-arn arn:aws:iam::198376985252:policy/gts-oiaries-dev-s3-access-policy --version-id v2 --region us-east-2

aws: [ERROR]: An error occurred (AccessDenied) when calling the SetDefaultPolicyVersion operation: User: arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform: iam:SetDefaultPolicyVersion on resource: policy arn:aws:iam::198376985252:policy/gts-oiaries-dev-s3-access-policy version v2 because no identity-based policy allows the iam:SetDefaultPolicyVersion action

C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws iam simulate-principal-policy --policy-source-arn arn:aws:iam::387340471575:role/aep-demo-aries-ecs-backend-task-role --action-names s3:ListBucket s3:GetObject s3:PutObject s3:DeleteObject --resource-arns arn:aws:s3:::aep-demo-aries-knowledge-bucket arn:aws:s3:::aep-demo-aries-knowledge-bucket/approved-files/test.md --region us-east-2 --output table

aws: [ERROR]: An error occurred (AccessDenied) when calling the SimulatePrincipalPolicy operation: User: arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform: iam:SimulatePrincipalPolicy on resource: arn:aws:iam::387340471575:role/aep-demo-aries-ecs-backend-task-role because no identity-based policy allows the iam:SimulatePrincipalPolicy action

C:\terraform\aries-terraform-aep-pgsql\environments\d
