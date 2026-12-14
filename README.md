
C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws iam set-default-policy-version --policy-arn arn:aws:iam::198376985252:policy/gts-oiaries-dev-s3-access-policy --version-id v2 --region us-east-2

aws: [ERROR]: An error occurred (AccessDenied) when calling the SetDefaultPolicyVersion operation: User: arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform: iam:SetDefaultPolicyVersion on resource: policy arn:aws:iam::198376985252:policy/gts-oiaries-dev-s3-access-policy version v2 because no identity-based policy allows the iam:SetDefaultPolicyVersion action

C:\terraform\aries-terraform-aep-pgsql\environments\dev>cd C:\terraform\aries-terraform-aep-pgsql

C:\terraform\aries-terraform-aep-pgsql>findstr /s /n /i "s3: knowledge-bucket knowledge_bucket" modules\iam*.tf

C:\terraform\aries-terraform-aep-
