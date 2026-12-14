C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws ecs describe-services --region us-east-2 --cluster aep-demo-aries-cluster --services aep-demo-aries-frontend aep-demo-aries-backend --query "services[].[serviceName,runningCount,desiredCount,deployments[0].rolloutState]" --output table
----------------------------------------------------
|                 DescribeServices                 |
+--------------------------+----+----+-------------+
|  aep-demo-aries-frontend |  1 |  1 |  COMPLETED  |
|  aep-demo-aries-backend  |  1 |  1 |  COMPLETED  |
+--------------------------+----+----+-------------+


C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws elbv2 describe-target-groups --region us-east-2 --query "TargetGroups[?contains(TargetGroupName,'aries')].[TargetGroupName,TargetGroupArn]" --output table
-----------------------------------------------------------------------------------------------------------------------------------------------
|                                                            DescribeTargetGroups                                                             |
+----------------------------+----------------------------------------------------------------------------------------------------------------+
|  aep-demo-aries-backend-tg |  arn:aws:elasticloadbalancing:us-east-2:387340471575:targetgroup/aep-demo-aries-backend-tg/bf52598f6de4c46b    |
|  aep-demo-aries-frontend-tg|  arn:aws:elasticloadbalancing:us-east-2:387340471575:targetgroup/aep-demo-aries-frontend-tg/0b5cbd6548946257   |
+----------------------------+----------------------------------------------------------------------------------------------------------------+


C:\terraform\aries-terraform-aep-pgsql\environments\dev>
