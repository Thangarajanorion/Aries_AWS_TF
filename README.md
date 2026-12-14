C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws iam set-default-policy-version --policy-arn arn:aws:iam::198376985252:policy/gts-oiaries-dev-s3-access-policy --version-id v2 --region us-east-2

aws: [ERROR]: An error occurred (AccessDenied) when calling the SetDefaultPolicyVersion operation: User: arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform: iam:SetDefaultPolicyVersion on resource: policy arn:aws:iam::198376985252:policy/gts-oiaries-dev-s3-access-policy version v2 because no identity-based policy allows the iam:SetDefaultPolicyVersion action

C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws iam simulate-principal-policy --policy-source-arn arn:aws:iam::387340471575:role/aep-demo-aries-ecs-backend-task-role --action-names s3:ListBucket s3:GetObject s3:PutObject s3:DeleteObject --resource-arns arn:aws:s3:::aep-demo-aries-knowledge-bucket arn:aws:s3:::aep-demo-aries-knowledge-bucket/approved-files/test.md --region us-east-2 --output table

aws: [ERROR]: An error occurred (AccessDenied) when calling the SimulatePrincipalPolicy operation: User: arn:aws:sts::387340471575:assumed-w), with the profile you used there:

cmd
aws iam set-default-policy-version --policy-arn arn:aws:iam::198376985252:policy/gts-oiaries-dev-s3-access-policy --version-id v2 --region us-east-2

Add --profile <your Orion dev profile> if that window doesn't use it by default, and --no-verify-ssl if you needed it there before. Since set-default-policy-version … v1 worked from that window, v2 should work there too.

2. For AEP: check the backend role's S3 access in the Terraform code

Your AEP role can't run the simulation, but the backend role's permissions come from your own Terraform, so you can read them there:

cmd
cd C:\terraform\aries-terraform-aep-pgsql
findstr /s /n /i "s3: knowledge-bucket knowledge_bucket" modules\iam\*.tf

Send me the output. I'm looking for:role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform: iam:SimulatePrincipalPolicy on resource: arn:aws:iam::387340471575:role/aep-demo-aries-ecs-backend-task-role because no identity-based policy allows the iam:SimulatePrincipalPolicy action

C:\terraform\aries-terraform-aep-pgsql\environments\d
