terraform untaint aws_route53_record.app

  lifecycle {
    ignore_changes = [policy]
  }


  terraform validate
terraform plan -var-file=aep.tfvars -target=module.ecs -out=ecs.tfplan
terraform show -no-color ecs.tfplan | findstr /c:"will be created" /c:"will be updated" /c:"must be replaced" /c:"will be destroyed"

pply:

cmd
terraform apply ecs.tfplan

5. Check the services:

cmd
aws ecs describe-services --region us-east-2 --cluster aep-demo-aries-cluster --services aep-demo-aries-backend aep-demo-aries-frontend --query "services[].[serviceName,status,runningCount,desiredCount]" --output table

(If th
