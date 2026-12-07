ries-terraform-aep-pgsql\environments\dev>aws ecs list-services --region us-east-2 --cluster aep-demo-aries-cluster --output table
-------------------------------------------------------------------------------------------------
|                                         ListServices                                          |
+-----------------------------------------------------------------------------------------------+
||                                         serviceArns                                         ||
|+---------------------------------------------------------------------------------------------+|
||  arn:aws:ecs:us-east-2:387340471575:service/aep-demo-aries-cluster/aep-demo-aries-frontend  ||
||  arn:aws:ecs:us-east-2:387340471575:service/aep-demo-aries-cluster/aep-demo-aries-backend   ||
|+---------------------------------------------------------------------------------------------+|


C:\terraform\aries-terraform-aep-pgsql\environments\dev>ws ecs describe-services --region us-east-2 --cluster aep-demo-aries-cluster --services aep-demo-aries-backend aep-demo-aries-frontend --query "services[].[serviceName,status,runningCount,desiredCount]" --output table
'ws' is not recognized as an internal or external command,
operable program or batch file.

C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws ecs describe-services --region us-east-2 --cluster aep-demo-aries-cluster --services aep-demo-aries-backend aep-demo-aries-frontend --query "services[].[serviceName,status,runningCount,desiredCount]" --output table
-------------------------------------------------
|               DescribeServices                |
+--------------------------+---------+----+-----+
|  aep-demo-aries-backend  |  ACTIVE |  0 |  1  |
|  aep-demo-aries-frontend |  ACTIVE |  1 |  1  |
+--------------------------+---------+----+-----+


C:\terraform\aries-terraform-aep-pgsql\e
