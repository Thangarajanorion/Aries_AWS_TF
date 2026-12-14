C:\terraform\aries-terraform-aep-pgsql\modules>aws s3 ls --region us-east-2 | findstr aries
2026-12-02 05:30:17 aep-demo-aries-incidents-bucket
2026-12-02 05:30:17 aep-demo-aries-knowledge-bucket
2026-11-24 17:30:17 aep-demo-aries-tfstate-387340471575

C:\terraform\aries-terraform-aep-pgsql\modules>aws s3 ls s3://aep-demo-aries-incidents-bucket/ --region us-east-2
                           PRE gateway-tools/

C:\terraform\aries-terraform-aep-pgsql\modules>cd C:\terraform\aries-terraform-aep-pgsql

C:\terraform\aries-terraform-aep-pgsql>findstr /s /n /i "incidents_prefix" *.tf *.tfvars
modules\gateway_tools\main.tf:41:        Condition = { StringLike = { "s3:prefix" = ["${var.incidents_prefix}*"] } }
modules\gateway_tools\main.tf:46:        Resource = "${var.incidents_bucket_arn}/${var.incidents_prefix}*"
modules\gateway_tools\main.tf:78:      INCIDENTS_PREFIX = var.incidents_prefix
modules\gateway_tools\variables.tf:17:variable "incidents_prefix" {

C:\terraform\aries-terraform-aep-pgsql>
