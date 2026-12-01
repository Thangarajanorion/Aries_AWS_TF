Check the certificate
cmd
aws acm list-certificates --region us-east-2 --profile aep-aries --query "CertificateSummaryList[].[DomainName,CertificateArn,Status]" --output table

You should see aries.cloud.aep.com with status ISSUED. Copy its ARN.

2. Update aep.tfvars
hcl
alb_certificate_arn = "arn:aws:acm:us-east-2:387340471575:certificate/<id>"
entra_tenant_id     = "<Directory (tenant) ID>"

Plus the client ID wherever your updated code expects it (the backend and front-end settings for AEP).
