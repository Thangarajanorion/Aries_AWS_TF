pply it:

cmd
terraform apply ecs.tfplan

It takes a few minutes (ECS waits for the services to start). Then check the services:

cmd
aws ecs list-services --region us-east-2 --cluster aep-demo-aries-cluster --output table
aws ecs describe-services --region us-east-2 --cluster aep-demo-aries-cluster --services aep-demo-aries-backend aep-demo-aries-frontend --query "services[].[serviceName,status,runningCount,desiredCount]" --output table

(If t
