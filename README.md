ve saved the new key in Secrets Manager):

cmd
terraform apply ecs.tfplan

If Terraform is still waiting after about 10 minutes, press Ctrl+C once. The change is already saved in AWS by then.

After 3–5 minutes, check the rollout:

cmd
aws ecs describe-services --region us-east-2 --cluster aep-demo-aries-cluster --services aep-demo-aries-backend --query "services[].[taskDefinition,runningCount,desiredCount,deployments[0].rolloutState]" --output text

✅ It
