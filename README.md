C:\terraform\aries-terraform-aep-pgsql>aws iam set-default-policy-version --policy-arn arn:aws:iam::198376985252:policy/gts-oiaries-dev-s3-access-policy --version-id v2 --region us-east-2 --no-verify-ssl
urllib3\connectionpool.py:1097: InsecureRequestWarning: Unverified HTTPS request is being made to host 'iam.amazonaws.com'. Adding certificate verification is strongly advised. See: https://urllib3.readthedocs.io/en/latest/advanced-usage.html#tls-warnings

aws: [ERROR]: An error occurred (AccessDenied) when calling the SetDefaultPolicyVersion operation: User: arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform: iam:SetDefaultPolicyVersion on resource: policy arn:aws:iam::198376985252:policy/gts-oiaries-dev-s3-access-policy version v2 because no identity-based policy allows the iam:SetDefaultPolicyVersion action

C:\terraform\aries-terraform-aep-pgsql>cd C:\terraform\aries-terraform-aep-pgsql

C:\terraform\aries-terraform-aep-pgsql>findstr /s /n /i "s3:" modules*.tf

C:\terraform\aries-ter
