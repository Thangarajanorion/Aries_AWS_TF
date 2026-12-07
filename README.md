terraform state list | findstr /c:"aws_ecs" /c:"aws_route53_record"
aws route53 list-resource-record-sets --hosted-zone-id Z07331021PJL72XPRQ45K --query "ResourceRecordSets[?Name=='aries.cloud.aep.com.']" --output table
