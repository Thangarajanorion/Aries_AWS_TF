quick confirmations:

cmd
aws ecs describe-services --region us-east-2 --cluster aep-demo-aries-cluster --services aep-demo-aries-backend aep-demo-aries-frontend --query "services[].[serviceName,runningCount,desiredCount]" --output table

Expected: both services at 1 / 1.

Open the site in the Citrix browser: https://aries.cloud.aep.com. The ARIES page should load.

What's left
