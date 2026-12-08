
C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws ecs describe-services --region us-east-2 --cluster aep-demo-aries-cluster --services aep-demo-aries-backend aep-demo-aries-frontend --query "services[].[serviceName,runningCount,desiredCount,deployments[0].rolloutState]" --output table
------------------------------------------------------
|                  DescribeServices                  |
+--------------------------+----+----+---------------+
|  aep-demo-aries-backend  |  1 |  1 |  COMPLETED    |
|  aep-demo-aries-frontend |  1 |  1 |  IN_PROGRESS  |
+--------------------------+----+----+---------------+


C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws ecs describe-services --region us-east-2 --cluster aep-demo-aries-cluster --services aep-demo-aries-backend aep-demo-aries-frontend --query "services[].[serviceName,runningCount,desiredCount,deployments[0].rolloutState]" --output table
------------------------------------------------------
|                  DescribeServices                  |
+--------------------------+----+----+---------------+
|  aep-demo-aries-backend  |  1 |  1 |  COMPLETED    |
|  aep-demo-aries-frontend |  1 |  1 |  IN_PROGRESS  |
+--------------------------+----+----+---------------+


C:\terraform\aries-terraform-aep-pgsql\environments\dev
