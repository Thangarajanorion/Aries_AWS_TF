C:\terraform\aries-terraform-aep-pgsql\environments\dev>cd C:\terraform\aries-terraform-aep-pgsql

C:\terraform\aries-terraform-aep-pgsql>findstr /s /n "00d83faf-f4c5-4ae7-a8d9-ab95021bb824 17c29566-c09c-42c8-bfc8-6a041ba809b2" *.tf *.tfvars
modules\ecs\main.tf:99:        { name = "AZURE_AUD", value = "00d83faf-f4c5-4ae7-a8d9-ab95021bb824" },
modules\ecs\main.tf:100:        { name = "AZURE_HOST_TENANT_ID", value = "17c29566-c09c-42c8-bfc8-6a041ba809b2" },
modules\ecs\main.tf:101:        { name = "AZURE_HOST_CLIENT_ID", value = "00d83faf-f4c5-4ae7-a8d9-ab95021bb824" },
modules\ecs\main.tf:182:          "value" : "00d83faf-f4c5-4ae7-a8d9-ab95021bb824"
modules\ecs\main.tf:186:          "value" : "https://login.microsoftonline.com/17c29566-c09c-42c8-bfc8-6a041ba809b2/oauth2/v2.0/authorize"

C:\terraform\aries-terraform-aep-pgsql>notepad modules\ecs\main.tf

C:\terraform\aries-terraform-aep-pgsql>findstr /s /n "00d83faf-f4c5-4ae7-a8d9-ab95021bb824 17c29566-c09c-42c8-bfc8-6a041ba809b2" *.tf *.tfvars

C:\terraform\aries-terraform-aep-pgsql>findstr /n "833e92de 15f3c881" modules\ecs\main.tf
99:        { name = "AZURE_AUD", value = "833e92de-cf9b-49b5-a847-f639e2bcc6a3" },
100:        { name = "AZURE_HOST_TENANT_ID", value = "15f3c881-6b03-4ff6-8559-77bf5177818f" },
101:        { name = "AZURE_HOST_CLIENT_ID", value = "833e92de-cf9b-49b5-a847-f639e2bcc6a3" },
182:          "value" : "833e92de-cf9b-49b5-a847-f639e2bcc6a3"
186:          "value" : "https://login.microsoftonline.com/15f3c881-6b03-4ff6-8559-77bf5177818f/oauth2/v2.0/authorize"

C:\terraform\aries-terraform-aep-pgsql>
