C:\terraform\aries-terraform-aep-pgsql\environments\dev>cd C:\terraform\aries-terraform-aep-pgsql

C:\terraform\aries-terraform-aep-pgsql>findstr /s /n "00d83faf-f4c5-4ae7-a8d9-ab95021bb824 17c29566-c09c-42c8-bfc8-6a041ba809b2" *.tf *.tfvars
modules\ecs\main.tf:99:        { name = "AZURE_AUD", value = "00d83faf-f4c5-4ae7-a8d9-ab95021bb824" },
modules\ecs\main.tf:100:        { name = "AZURE_HOST_TENANT_ID", value = "17c29566-c09c-42c8-bfc8-6a041ba809b2" },
modules\ecs\main.tf:101:        { name = "AZURE_HOST_CLIENT_ID", value = "00d83faf-f4c5-4ae7-a8d9-ab95021bb824" },
modules\ecs\main.tf:182:          "value" : "00d83faf-f4c5-4ae7-a8d9-ab95021bb824"
modules\ecs\main.tf:186:          "value" : "https://login.microsoftonline.com/17c29566-c09c-42c8-bfc8-6a041ba809b2/oauth2/v2.0/authorize"

C:\terraform\aries-terraform-a
