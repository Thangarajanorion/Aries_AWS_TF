C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws elbv2 describe-target-health --region us-east-2 --target-group-arn arn:aws:elasticloadbalancing:us-east-2:387340471575:targetgroup/aep-demo-aries-backend-tg/bf52598f6de4c46b --query "TargetHealthDescriptions[].[Target.Id,TargetHealth.State,TargetHealth.Reason]" --output table
------------------------------------
|       DescribeTargetHealth       |
+--------------+-----------+-------+
|  10.203.0.71 |  healthy  |  None |
+--------------+-----------+-------+


C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws elbv2 describe-target-health --region us-east-2 --target-group-arn arn:aws:elasticloadbalancing:us-east-2:387340471575:targetgroup/aep-demo-aries-frontend-tg/0b5cbd6548946257 --query "TargetHealthDescriptions[].[Target.Id,TargetHealth.State,TargetHealth.Reason]" --output table
-------------------------------------
|       DescribeTargetHealth        |
+---------------+-----------+-------+
|  10.203.0.178 |  healthy  |  None |
+---------------+-----------+-------+


C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws rds describe-db-instances --region us-east-2 --query "DBInstances[].[DBInstanceIdentifier,DBInstanceStatus,Endpoint.Address]" --output table
--------------------------------------------------------------------------------------------------
|                                       DescribeDBInstances                                      |
+-------------------+------------+---------------------------------------------------------------+
|  aep-demo-aries-db|  available |  aep-demo-aries-db.casy8urznjvo.us-east-2.rds.amazonaws.com   |
+-------------------+------------+---------------------------------------------------------------+


C:\terraform\aries-terraform-aep-pg
