apply.

cmd
terraform apply ecs.tfplan

If Terraform is still waiting after about 10 minutes, press Ctrl+C once. The setting is saved in AWS by then.

After 3–5 minutes, check:

cmd
aws ecs describe-services --region us-east-2 --cluster aep-demo-aries-cluster --services aep-demo-aries-frontend --query "services[].[healthCheckGracePeriodSeconds,runningCount,desiredCount,deployments[0].rolloutState]" --output text
Result	Next step
180 1 1 COMPLETED	✅ Test sign-in
180 ... IN_PROGRESS (still there after 5 min)	Run the force-new-deployment command below, then check again after 5 min
FAILED, or a task keeps restarting	Send me the events (command below)

Force a new deployment:

cmd
aws ecs update-service --region us-east-2 --cluster aep-demo-aries-cluster --service aep-demo-aries-frontend --force-new-deployment --query "service.deployments[0].rolloutState" --output text

Events, if it's stuck:

cmd
aws ecs describe-services --region us-east-2 --cluster aep-demo-aries-cluster --services aep-demo-aries-frontend --query "services[].events[0:5].message" --output text

Sign-in test (on
