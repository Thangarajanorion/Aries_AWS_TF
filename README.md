aws ecs describe-task-definition --region us-east-2 --task-definition aep-demo-aries-backend --query "taskDefinition.containerDefinitions[0].environment[?contains(name,'INDEX')]" --output table


cd C:\terraform\aries-terraform-aep-pgsql
findstr /s /n /i "index_name incidents_index index-incidents incidents-idx" *.tf *.tfvars


C:\terraform\aries-terraform-aep-pgsql>aws ecs describe-task-definition --region us-east-2 --task-definition aep-demo-aries-backend --query "taskDefinition.containerDefinitions[0].environment[?contains(name,'INDEX')]" --output table
-------------------------------------------------------
|               DescribeTaskDefinition                |
+-------------------------------+---------------------+
|             name              |        value        |
+-------------------------------+---------------------+
|  AZURE_SEARCH_INDEX_NAME_OPS  |  rag-1748433167477  |
|  AZURE_SEARCH_INDEX_INCIDENTS |  rag-1755084774466  |
+-------------------------------+---------------------+


C:\terraform\aries-terraform-aep-pgsql>cd C:\terraform\aries-terraform-aep-pgsql

C:\terraform\aries-terraform-aep-pgsql>findstr /s /n /i "index_name incidents_index index-incidents incidents-idx" *.tf *.tfvars
environments\dev\aep.tfvars:138:incident_index_name  = "aries-incidents-idx"
environments\dev\main.tf:63:  opensearch_vector_index    = var.create_opensearch ? module.opensearch[0].vector_index_name : "${var.name_prefix}-kb-idx"
environments\dev\main.tf:330:  opensearch_vector_index_name = local.opensearch_vector_index
environments\dev\main.tf:386:  incident_index_name = var.incident_index_name
environments\dev\variables.tf:216:variable "incident_index_name" {
environments\dev\variables.tf:219:  default     = "aries-incidents-idx"
modules\bedrock\main.tf:58:      vector_index_name = var.opensearch_vector_index_name
modules\bedrock\variables.tf:63:variable "opensearch_vector_index_name" {
modules\ecs\main.tf:107:        { name = "AZURE_SEARCH_INDEX_NAME_OPS", value = "rag-1748433167477" },
modules\opensearch\main.tf:163:output "vector_index_name" {
modules\retention\main.tf:208:      AOSS_INDEX     = var.incident_index_name
modules\retention\outputs.tf:32:    var.incident_index_name,
modules\retention\variables.tf:45:variable "incident_index_name" {
modules\retention\variables.tf:52:  description = "Field queried to determine document age. NOTE: in aries-incidents-idx, ticket_creation_date is mapped as TEXT, not date. Text fields must be queried via their .keyword subfield, hence the default below. If the field is ever remapped to a true date type, drop the .keyword suffix."

C:\terraform\aries-terraform-aep-pgsql>
