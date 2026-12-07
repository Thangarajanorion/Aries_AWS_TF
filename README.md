\terraform\aries-terraform-aep-pgsql\environments\dev>terraform state list | findstr /c:"aws_ecs" /c:"aws_route53_record"
aws_route53_record.app

C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws route53 list-resource-record-sets --hosted-zone-id Z07331021PJL72XPRQ45K --query "ResourceRecordSets[?Name=='aries.cloud.aep.com.']" --output table
--------------------------------------------------------------------------------------------------
|                                     ListResourceRecordSets                                     |
+----------------------+-------------------------------------------------------------------------+
|  Name                |  aries.cloud.aep.com.                                                   |
|  Type                |  A                                                                      |
+----------------------+-------------------------------------------------------------------------+
||                                          AliasTarget                                         ||
|+-----------------------+----------------------------------------------------------------------+|
||  DNSName              |  internal-aep-demo-aries-alb-386754273.us-east-2.elb.amazonaws.com.  ||
||  EvaluateTargetHealth |  True                                                                ||
||  HostedZoneId         |  Z3AADJGX6KTTL2                                                      ||
|+-----------------------+----------------------------------------------------------------------+|


C:\terraform\aries-terraform-
