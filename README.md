tificate ARN into aep.tfvars:

hcl
alb_certificate_arn = "arn:aws:acm:us-east-2:387340471575:certificate/cc51c7aa-3339-4bf8-9b78-85018610da13"

About "None" in the Status column: that's most likely your older AWS CLI (2.7.32), which doesn't return the status in this list. Check it directly:

cmd
aws acm describe-certificate --certificate-arn arn:aws:acm:us-east-2:387340471575:certificate/cc51c7aa-3339-4bf8-9b78-85018610da13 --region us-east-2 --profile aep-aries --query "Certificate.[DomainName,Status,NotAfter,InUseBy]" --output table

Expected: aries.cloud.aep.com, status ISSUED, and the expiry date (NotAfter); note it, so the certifica
