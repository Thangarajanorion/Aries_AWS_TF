cd C:\terraform\aries-terraform-aep-pgsql\modules
findstr /s /n /i "s3:" *.tf


Please send me an email with these 4 things:
1.	The set of AWS subnets that the connection will originate from.
2.	The names and IPs of the assets on-premises that will receive the connections.
3.	The ports that will be used to make the connections. 
4.	Justification for the connection.



C:\terraform\aries-terraform-aep-pgsql>aws iam set-default-policy-version --policy-arn arn:aws:iam::198376985252:policy/gts-oiaries-dev-s3-access-policy --version-id v2 --region us-east-2 --no-verify-ssl --profile aep-aries
urllib3\connectionpool.py:1097: InsecureRequestWarning: Unverified HTTPS request is being made to host 'iam.amazonaws.com'. Adding certificate verification is strongly advised. See: https://urllib3.readthedocs.io/en/latest/advanced-usage.html#tls-warnings

aws: [ERROR]: An error occurred (AccessDenied) when calling the SetDefaultPolicyVersion operation: User: arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform: iam:SetDefaultPolicyVersion on resource: policy arn:aws:iam::198376985252:policy/gts-oiaries-dev-s3-access-policy version v2 because no identity-based policy allows the iam:SetDefaultPolicyVersion action

C:\terraform\aries-terraform-aep-pgsql>cd C:\terraform\aries-terraform-aep-pgsql\modules

C:\terraform\aries-terraform-aep-pgsql\modules>findstr /s /n /i "s3:" *.tf
agentcore_gateway\main.tf:19:  # "s3://bucket/key" -> "arn:aws:s3:::bucket/key"
agentcore_gateway\main.tf:24:    ) : "arn:aws:s3:::${trimprefix(uri, "s3://")}"
agentcore_gateway\main.tf:70:        Action   = "s3:GetObject"
agentcore_gateway\variables.tf:68:      tool_schema_s3_uri - s3://bucket/key of the JSON tool definitions for this function
agentcore_gateway\variables.tf:84:      spec_s3_uri               - s3://bucket/key of the OpenAPI 3 spec
gateway_tools\main.tf:39:        Action    = "s3:ListBucket"
gateway_tools\main.tf:41:        Condition = { StringLike = { "s3:prefix" = ["${var.incidents_prefix}*"] } }
gateway_tools\main.tf:45:        Action   = "s3:GetObject"
gateway_tools\outputs.tf:7:  value = "s3://${aws_s3_object.tool_schema.bucket}/${aws_s3_object.tool_schema.key}"
iam\bedrock_agent_role.tf:104:        Action   = ["s3:GetObject", "s3:ListBucket"]
iam\main.tf:108:        "s3:*"
osi_scheduler\main.tf:101:        Action   = "s3:ListBucket"
osi_scheduler\main.tf:102:        Resource = [for b in local.bucket_names : "arn:aws:s3:::${b}"]
retention\main.tf:105:          "s3:DeleteObject",
retention\main.tf:106:          "s3:DeleteObjectVersion"
retention\main.tf:112:        Action   = ["s3:ListBucket"]
s3\main.tf:42:# s3:PutBucketPublicAccessBlock and public access is blocked at account level.
s3\variables.tf:76:  description = "Create the per-bucket S3 public access blocks; false where an SCP denies s3:PutBucketPublicAccessBlock"

C:\terraform\aries-terraform-aep-pgsql\modules>
