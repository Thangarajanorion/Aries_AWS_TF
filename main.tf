aws ecs describe-services --region us-east-2 --cluster aep-demo-aries-cluster --services aep-demo-aries-frontend aep-demo-aries-backend --query "services[].[serviceName,runningCount,desiredCount,deployments[0].rolloutState]" --output table
aws rds describe-db-instances --region us-east-2 --query "DBInstances[].[DBInstanceIdentifier,DBInstanceStatus]" --output table


aws logs tail /ecs/aep-demo-aries-backend --region us-east-2 --since 60m --format short --filter-pattern "?ERROR ?AccessDenied ?Timeout ?failed ?partial ?Forbidden"


EP=https://0r09ws8b3k6na7y663cj.us-east-2.aoss.amazonaws.com
python3 aoss.py GET "$EP/aries-ops-knowledge-idx/_count"
python3 aoss.py GET "$EP/aries-incidents-idx/_count"
