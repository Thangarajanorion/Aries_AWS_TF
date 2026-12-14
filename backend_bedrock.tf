cd C:\terraform\aries-terraform-aep-pgsql\environments\dev
findstr /n /i "opensearch_collection_arn existing_opensearch" aep.tfvars main.tf
C:\terraform\aries-terraform-aep-pgsql\environments\dev>findstr /n /i "opensearch_collection_arn existing_opensearch" aep.tfvars main.tf
aep.tfvars:98:existing_opensearch_endpoint       = "https://0r09ws8b3k6na7y663cj.us-east-2.aoss.amazonaws.com"
aep.tfvars:99:existing_opensearch_collection_arn = "arn:aws:aoss:us-east-2:387340471575:collection/0r09ws8b3k6na7y663cj"
main.tf:60:  opensearch_endpoint        = var.create_opensearch ? module.opensearch[0].opensearch_endpoint : var.existing_opensearch_endpoint
main.tf:61:  opensearch_collection_arn  = var.create_opensearch ? module.opensearch[0].opensearch_serverless_collection_arn : var.existing_opensearch_collection_arn
main.tf:107:  opensearch_collection_arn = var.create_opensearch ? null : var.existing_opensearch_collection_arn
main.tf:329:  opensearch_collection_arn    = local.opensearch_collection_arn
main.tf:377:  opensearch_collection_arn  = local.opensearch_collection_arn

C:\terraform\aries-terraform-aep-pgsql\envi
