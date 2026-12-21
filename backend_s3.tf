
│ Warning: Applied changes may be incomplete
│
│ The plan was created with the -target option in effect, so some changes requested in the configuration may have been
│ ignored and the output values may not be fully updated. Run the following command to verify that no other changes are
│ pending:
│     terraform plan
│
│ Note that the -target option is not suitable for routine use, and is provided only for exceptional situations such as
│ recovering from errors or mistakes, or when Terraform specifically suggests to use it as part of an error message.
╵
╷
│ Error: creating OpenSearch Ingestion Pipeline (aep-demo-aries-knowledge)
│
│   with aws_osis_pipeline.knowledge,
│   on osi_pipeline.tf line 330, in resource "aws_osis_pipeline" "knowledge":
│  330: resource "aws_osis_pipeline" "knowledge" {
│
│ operation error OSIS: CreatePipeline, https response error StatusCode: 403, RequestID:
│ 903dfa8f-5f55-4516-b58a-aff1faf030d4, AccessDeniedException: User:
│ arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com
│ is not authorized to perform: osis:CreatePipeline on resource:
│ arn:aws:osis:us-east-2:387340471575:pipeline/aep-demo-aries-knowledge because no identity-based policy allows the
│ osis:CreatePipeline action
╵
╷
│ Error: creating OpenSearch Ingestion Pipeline (aep-demo-aries-incidents)
│
│   with aws_osis_pipeline.incidents,
│   on osi_pipeline.tf line 352, in resource "aws_osis_pipeline" "incidents":
│  352: resource "aws_osis_pipeline" "incidents" {
│
│ operation error OSIS: CreatePipeline, https response error StatusCode: 403, RequestID:
│ 3629ef8b-5882-4859-88da-c6b6ab2de423, AccessDeniedException: User:
│ arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com
│ is not authorized to perform: osis:CreatePipeline on resource:
│ arn:aws:osis:us-east-2:387340471575:pipeline/aep-demo-aries-incidents because no identity-based policy allows the
│ osis:CreatePipeline action
╵

C:\terraform\aries-terraform-aep-pgsql\environmen
