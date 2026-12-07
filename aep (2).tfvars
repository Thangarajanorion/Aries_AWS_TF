# AEP deployment of ARIES (RDS for PostgreSQL version)
# Run: terraform plan -var-file=aep.tfvars
# Updated 07 Dec 2026: OpenSearch, guardrail, knowledge base and AgentCore Gateway
# were created manually by AEP (Guru) and are passed in below as existing services.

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
# Schedule is intentionally NOT set: it stops/starts EC2 and RDS automatically.
# CONFIRM: AEP's standard asks for an EMAIL address in ProductOwner, and a cost center in DeptID.
tags = {
  ProductName        = "ARIES"
  ProductOwner       = "Mark Ritchey"
  Team               = "DevOps"
  DeptID             = "Infra"
  DataClassification = "Internal"
  BusinessUnit       = "Infra"
  Backup             = "False"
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
# with the existing S3 gateway endpoint (vpce-0e27de5b7e888940b) already attached.
route_table_id = "rtb-0a6c50d12be3ba392"

# ---------------- Entry point (internal ALB) ----------------
# Imported certificate for aries.cloud.aep.com (ACM, us-east-2, status ISSUED)
alb_certificate_arn = "arn:aws:acm:us-east-2:387340471575:certificate/cc51c7aa-3339-4bf8-9b78-85018610da13"

# AEP networks allowed to reach ARIES on HTTPS 443
alb_ingress_cidrs = ["10.0.0.0/8"]

app_url = "https://aries.cloud.aep.com"

# ---------------- DNS (Route 53) ----------------
# Used by the Route 53 record (data "aws_route53_zone" "app" / resource "aws_route53_record" "app").
route53_zone_id = "Z07331021PJL72XPRQ45K" # cloud.aep.com (public)
app_hostname    = "aries.cloud.aep.com"

# ---------------- VPC endpoints ----------------
# Not needed: traffic goes through the Transit Gateway to AEP's network (confirmed with AEP),
# and creating VPC endpoints is denied by the AEP SCP (p-wm9shb2r).
interface_endpoint_services = []

# The S3 gateway endpoint already exists on rtb-0a6c50d12be3ba392: do not create another
create_s3_gateway_endpoint = false

# ---------------- AEP guardrails ----------------
# New IAM roles must carry the AEP permissions boundary
iam_permissions_boundary_arn = "arn:aws:iam::387340471575:policy/AEPCloudBoundary"

# S3 public access is blocked at the account level; bucket-level changes are denied (SCP p-fwm6jhgn)
manage_bucket_public_access_block = false

# ---------------- Database (RDS for PostgreSQL, Single-AZ) ----------------
db_name              = "appdb"
db_user              = "dbadmin"
db_engine_version    = "15.20" # 15.13 is not offered for RDS PostgreSQL in us-east-2
db_instance_class    = "db.t3.medium"
db_allocated_storage = 50
db_multi_az          = false

# AWS managed key (aws/rds), as agreed for the demo
db_kms_key_arn = null

# ---------------- AI services created manually by AEP (07 Dec 2026) ----------------
# These variables are added by the Terraform change (optional services); adjust the names
# if the change names them differently.
create_opensearch        = false
create_bedrock_kb        = false
create_bedrock_agent     = false # Bedrock Agents Classic is in maintenance mode; ARIES does not use it
create_guardrail         = false
create_agentcore_gateway = false

# OpenSearch Serverless: collection aep-demo-aries-kb, index aep-demo-aries-kb-idx,
# private access through VPC endpoint vpce-038b1b8c2b1fb17b4
existing_opensearch_endpoint       = "https://0r09ws8b3k6na7y663cj.us-east-2.aoss.amazonaws.com"
existing_opensearch_collection_arn = "arn:aws:aoss:us-east-2:387340471575:collection/0r09ws8b3k6na7y663cj"

# Bedrock knowledge base aep-demo-aries-kb (data source HCF1MPRFOX, bucket aep-demo-aries-knowledge-bucket)
existing_knowledge_base_id = "JPAYT4GPBD"

# Bedrock guardrail aep-demo-aries-guardrail
existing_guardrail_id      = "xbfqacxps4mk"
existing_guardrail_version = "1"

# AgentCore Gateway aep-demo-aries-gateway (target incident-tools)
existing_agentcore_gateway_url = "https://aep-demo-aries-gateway-huy6rdqygn.gateway.bedrock-agentcore.us-east-2.amazonaws.com/mcp"
existing_agentcore_gateway_arn = "arn:aws:bedrock-agentcore:us-east-2:387340471575:gateway/aep-demo-aries-gateway-huy6rdqygn"

# ---------------- Bedrock models ----------------
# Tested 07 Dec 2026: Claude Sonnet 4.6 and Titan Text Embeddings V2 both respond in us-east-2
bedrock_inference_profile_id = "us.anthropic.claude-sonnet-4-6"

# Not used when the knowledge base and OpenSearch are existing services
create_knowledge_base     = false
aoss_admin_principal_arns = []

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

# ---------------- AgentCore Gateway (only used if Terraform creates the gateway) ----------------
agentcore_gateway_authorizer_type       = "AWS_IAM"
agentcore_gateway_jwt_allowed_audiences = []
agentcore_gateway_jwt_allowed_clients   = []

agentcore_gateway_lambda_targets     = {}
agentcore_gateway_openapi_targets    = {}
agentcore_gateway_mcp_server_targets = {}
