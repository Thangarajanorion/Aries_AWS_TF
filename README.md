C:\terraform\aries-terraform-aep-pgsql>aws acm describe-certificate --certificate-arn arn:aws:acm:us-east-2:387340471575:certificate/cc51c7aa-3339-4bf8-9b78-85018610da13 --region us-east-2 --profile aep-aries --query "Certificate.[DomainName,Status,NotAfter,InUseBy]" --output table

Row should have 1 elements, instead it has 0

C:\terraform\aries-terraf
