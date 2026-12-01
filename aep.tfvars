# AEP deployment of ARIES (RDS for PostgreSQL version)
# Run: terraform plan -var-file=aep.tfvars
# Lines marked "CONFIRM" still need a value or a check before apply.

project     = "aries"
environment = "aep-demo"
name_prefix = "aep-demo-aries"

# ---------------- Account ----------------
aws_region     = "us-east-2"
aws_account_id = "387340471575"
aws_profile    = "aep-aries"

# ---------------- Tags (provider default_tags) ----------------
# Keys follow the AEP tagging standard (ProductName, ProductOwner, Team, DeptID,
# DataClassification, BusinessUnit are required).
# CONFIRM: the values with AEP (Guru). "ProductName" must be the pre-authorised application name.
# Schedule is intentionally NOT set: it stops/starts EC2 and RDS automatically.
tags = {
  ProductName        = "ARIES"                 # CONFIRM: pre-authorised application name
  ProductOwner       = "<owner email>"         # CONFIRM: team or person responsible
  Team               = "<team name>"           # CONFIRM
  DeptID             = "<cost center>"         # CONFIRM: cost center for billing
  DataClassification = "Internal"              # CONFIRM: Public, Internal, Confidential or Confidential Special handling
  BusinessUnit       = "<business unit>"       # CONFIRM
  Backup             = "False"                 # optional; RDS automated backups are enabled separately
  Deployment         = "aep_demo_ecs"
}

# ---------------- Existing network (Esri-Sb_VPC) ----------------
# Looked up read-only; this code does not change the VPC, subnets or route tables.
# VPC address range: 10.203.0.0/24 (256 addresses)
vpc_id = "vpc-0bee26f8fe1b724b8" # Esri-Sb_VPC

# Each subnet is a /26 (subnet mask 255.255.255.192, 64 addresses, 59 usable)
subnet_ids = [
  "subnet-0ead5c457a155d8c1", # esri-sb_Private_1  us-east-2a  10.203.0.0/26    (10.203.0.0   - 10.203.0.63)
  "subnet-07c2722ae346deedc", # esri-sb_Private_2  us-east-2b  10.203.0.64/26   (10.203.0.64  - 10.203.0.127)
  "subnet-00b91cc1c13e3e4f9", # esri-sb_Private_3  us-east-2c  10.203.0.128/26  (10.203.0.128 - 10.203.0.191)
]

# Main route table of the esri subnets: 10.0.0.0/8 and 0.0.0.0/0 -> tgw-02ac34f9cf5cc3667,
# with the existing S3 gateway endpoint already attached.
route_table_id = "rtb-0a6c50d12be3ba392"

# ---------------- Entry point (internal ALB) ----------------
# CONFIRM: paste the ARN of the imported certificate for aries.cloud.aep.com
#   aws acm list-certificates --region us-east-2 --profile aep-aries --query "CertificateSummaryList[].[DomainName,CertificateArn,Status]" --output table
alb_certificate_arn = "arn:aws:acm:us-east-2:387340471575:certificate/REPLACE-WITH-CERTIFICATE-ID"

# AEP networks allowed to reach ARIES on HTTPS 443 (CONFIRM if users come from other ranges)
alb_ingress_cidrs = ["10.0.0.0/8"]

app_url = "https://aries.cloud.aep.com"

# ---------------- DNS (Route 53) ----------------
# Only used if the Route 53 record was added to this version of the code
# (data "aws_route53_zone" "app" / resource "aws_route53_record" "app" in main.tf).
route53_zone_id = "Z07331021PJL72XPRQ45K" # cloud.aep.com (public)
app_hostname    = "aries.cloud.aep.com"

# ---------------- VPC endpoints ----------------
# None of these exist in Esri-Sb_VPC (checked 24 Nov 2026).
interface_endpoint_services = [
  "bedrock-runtime",
  "bedrock-agent-runtime",
  "bedrock-agentcore.gateway",
  "secretsmanager",
  "ecr.api",
  "ecr.dkr",
  "logs",
  "sts",
  "kms",
]

# The S3 gateway endpoint already exists on rtb-0a6c50d12be3ba392: do not create another
create_s3_gateway_endpoint = false

# ---------------- Database (RDS for PostgreSQL, Single-AZ) ----------------
db_name              = "appdb"
db_user              = "dbadmin"
db_engine_version    = "15.20" # 15.13 is not offered for RDS PostgreSQL in us-east-2
db_instance_class    = "db.t3.medium"
db_allocated_storage = 50
db_multi_az          = false

# AWS managed key (aws/rds), as agreed for the demo
db_kms_key_arn = null

# ---------------- OpenSearch Serverless / Bedrock ----------------
# CONFIRM: add your SSO role ARN so you can create the OpenSearch indexes after the apply
#   (IAM > Roles > search AWSReservedSSO_AWS_Sandbox_Developers > copy the ARN)
aoss_admin_principal_arns = []

# Pass 1: false. Pass 2: true, after the vector index has been created.
create_knowledge_base = false

# CONFIRM: exact inference profile ID in the Bedrock console (us-east-2)
bedrock_inference_profile_id = "us.anthropic.claude-sonnet-4-6"

# ---------------- Identity (Microsoft Entra ID) ----------------
# App registration "Aries User Authentication"
#   Application (client) ID: 833e92de-cf9b-49b5-a847-f639e2bcc6a3
#   (set it in the variable your code uses for the Entra client ID, if one exists)
entra_tenant_id = "15f3c881-6b03-4ff6-8559-77bf5177818f"

# CONFIRM: what the identity module uses this for (check modules/identity)
domain_name = "aep.com"

sso_admin_group_name    = "Admins"
sso_dev_group_name      = "Developers"
sso_readonly_group_name = "ReadOnly"

# ---------------- Images (pushed to ECR on 25 Nov 2026) ----------------
image_tag_backend  = "main-20261124-279568-api"
image_tag_frontend = "20261124-279502-fe"

# ---------------- Retention (all off: nothing is deleted) ----------------
incident_index_name  = "aries-incidents-idx"
incident_query_field = "ticket_creation_date.keyword"
retention_days       = 90

incident_retention_enabled = false
delete_s3_objects          = true
retention_dry_run          = true
retention_schedule_enabled = false

additional_access_principals = []

# ---------------- AgentCore Gateway ----------------
agentcore_gateway_authorizer_type       = "AWS_IAM"
agentcore_gateway_jwt_allowed_audiences = []
agentcore_gateway_jwt_allowed_clients   = []

agentcore_gateway_lambda_targets     = {}
agentcore_gateway_openapi_targets    = {}
agentcore_gateway_mcp_server_targets = {}
