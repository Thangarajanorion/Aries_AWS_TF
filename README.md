C:\terraform\aries-terraform-aep-pgsql\environments\dev>more +36 ecs-plan.txt | findstr /n "name value ENVIRONMENT" findstr /n "ENVIRONMENT" C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf
FINDSTR: Cannot open findstr
FINDSTR: Cannot open /n
FINDSTR: Cannot open ENVIRONMENT
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:5:  name = "${var.name_prefix}-cluster"
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:12:  name              = "/ecs/${var.name_prefix}-backend"
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:17:  name              = "/ecs/${var.name_prefix}-frontend"
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:56:    for name, value in {
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:64:    } : { name = name, value = value } if value != null && value != ""
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:72:  family                   = "${var.name_prefix}-backend"
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:82:      name  = "backend"
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:92:        { name = "WEBHOOK_USERNAME", value = "servicenow_background_user" },
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:93:        { name = "EASYVISTA_BASE_URL", value = "https://instance.easyvista.com" },
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:94:        { name = "EASYVISTA_ACCOUNT_ID", value = "50005" },
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:95:        { name = "EASYVISTA_USERNAME", value = "servicenow_background_user" },
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:96:        { name = "EASYVISTA_WEBHOOK_USERNAME", value = "servicenow_background_user" },
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:97:        { name = "AZURE_AUTHORITY", value = "https://login.microsoftonline.com" },
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:98:        { name = "AZURE_SCOPE", value = "https://graph.microsoft.com/.default" },
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:99:        { name = "AZURE_AUD", value = "833e92de-cf9b-49b5-a847-f639e2bcc6a3" },
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:100:        { name = "AZURE_HOST_TENANT_ID", value = "15f3c881-6b03-4ff6-8559-77bf5177818f" },
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:101:        { name = "AZURE_HOST_CLIENT_ID", value = "833e92de-cf9b-49b5-a847-f639e2bcc6a3" },
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:102:        { name = "AZURE_DATA_TENANT_ID", value = "adbbbd82-76e5-4952-8531-3cc59f3c1fdd" },
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:103:        { name = "AZURE_DATA_CLIENT_ID", value = "eeefd71e-60ef-49ca-a78e-0f4ff343d5d3" },
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:104:        { name = "AZURE_STORAGE_ACCOUNT_NAME_OPS", value = "storage4cometdashboard" },
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:105:        { name = "SERVICENOW_USERNAME", value = "aries.user" },
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:106:        { name = "AZURE_SEARCH_ENDPOINT_OPS", value = "https://ops-knowledge.search.windows.net" },
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:107:        { name = "AZURE_SEARCH_INDEX_NAME_OPS", value = "rag-1748433167477" },
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:108:        { name = "AZURE_SEARCH_INDEX_INCIDENTS", value = "rag-1755084774466" },
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:109:        { name = "AZURE_OPENAI_ENDPOINT", value = "https://aries-resource.services.ai.azure.com/api/projects/aries" },
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:110:        { name = "AZURE_OPENAI_API_VERSION", value = "2025-01-01-preview" },
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:111:        { name = "KEY_VAULT_URL", value = "" },
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:112:        { name = "ADMIN_GROUP", value = "5d63fec6-9a47-4751-bc29-fd0ede423b8c" },
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:113:        { name = "ENGINEER_GROUP", value = "b1469e1b-d3fb-4668-801e-39561dc6167f" },
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:114:        { name = "PRACTITIONER_GROUP", value = "53b5e8b6-a2ff-4a48-84d0-54dd0d0b2d54" },
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:115:        { name = "LOG_LEVEL", value = "DEBUG" },
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:116:        { name = "LOG_FORMATTER", value = "json" },
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:117:        { name = "SERVICENOW_BASE_URL", value = "https://oismartsupportdev.service-now.com" },
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:118:        { name = "ENVIRONMENT", value = "production" },
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:119:        { name = "REVISION", value = "102768" },
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:120:        { name = "LICENSE_PUBLIC_KEY", value = "" },
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:121:        { name = "AZURE_STORAGE_ACCOUNT_NAME", value = "storage4cometdashboard" },
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:122:        { name = "AZURE_DEVOPS_ORG", value = "OrionSystemsIntegratorsLLC" },
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:123:        { name = "AZURE_DEVOPS_PROJECT", value = "Comet" },
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:124:        { name = "AWS_BILLING_REGION", value = "us-east-1" },
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:125:        { name = "AZURE_STORAGE_ACCOUNT_NAME_FINOPS", value = "cometbillingexport" },
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:126:        { name = "FINOPS_RG", value = "oi-aries-maf-rg,cometcopilotazbe,aries_rg" },
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:127:        { name = "FINOPS_CONTAINER_NAME", value = "coifocuscostexport" },
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:128:        { name = "FINOPS_EXPORT_PREFIX", value = "costexport/coisanbox01-focus-cost" },
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:129:        { name = "FINOPS_CSV_FILENAME", value = "part_0_0001.csv" },
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:130:        { name = "ENVIRONMENT", value = "Developement" },
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:131:        { name = "AZURE_STORAGE_ACCOUNT_NAME_KB", value = "cometbillingexport" }
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:137:          name      = key
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:138:          valueFrom = "${var.backend_secret_arn}:${key}::"
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:145:          awslogs-group         = aws_cloudwatch_log_group.backend.name
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:158:  family                   = "${var.name_prefix}-frontend"
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:168:      name  = "frontend"
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:177:          "name" : "REACT_APP_BASE_URL",
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:178:          "value" : var.app_url
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:181:          "name" : "REACT_APP_CLIENT_ID",
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:182:          "value" : "833e92de-cf9b-49b5-a847-f639e2bcc6a3"
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:185:          "name" : "REACT_APP_AUTHORITY",
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:186:          "value" : "https://login.microsoftonline.com/15f3c881-6b03-4ff6-8559-77bf5177818f/oauth2/v2.0/authorize"
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:189:          "name" : "REACT_APP_REDIRECT_URI",
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:190:          "value" : var.app_url
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:193:          "name" : "GENERATE_SOURCEMAP",
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:194:          "value" : "false"
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:197:          "name" : "REVISION",
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:198:          "value" : "102769"
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:204:          awslogs-group         = aws_cloudwatch_log_group.frontend.name
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:217:  name                              = "${var.name_prefix}-backend"
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:232:    container_name   = "backend"
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:241:  name            = "${var.name_prefix}-frontend"
C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf:257:    container_name   = "frontend"

C:\terraform\aries-terraform-aep-pgsql\environments\dev>more +36 ecs-plan.txt | findstr /n "name value ENVIRONMENT"
5:                            name  = "ENGINEER_GROUP"
6:                            value = "b1469e1b-d3fb-4668-801e-39561dc6167f"
9:                          + name  = "ENVIRONMENT"
10:                          + value = "production"
13:                            name  = "ENVIRONMENT"
14:                            value = "Developement"
20:                    name             = "backend"

C:\terraform\aries-terraform-aep-pgsql\environments\dev>findstr /n "ENVIRONMENT" C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf
118:        { name = "ENVIRONMENT", value = "production" },
130:        { name = "ENVIRONMENT", value = "Developement" },

C:\terraform\aries-terraform-aep-pgsql\envir
