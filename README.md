ted", and on the next apply it would delete and recreate it (and fail at the same step again). Prevent that:

cmd
terraform untaint aws_route53_record.app

2. ECS was NOT created ❌ (no aws_ecs resources in the state). It wasn't refused on its own: Terraform skips anything that depends on a resource that failed. Here, ECS waits for the IAM policy update (error 2) and/or the retention Lambda (error 3).

See exactly what's still pending
cmd
terraform plan -var-file=aep.tfvars -out=aep.tfplan
terraform show -no-color aep.tfplan > plan.txt
findstr /c:"will be created" /c:"will be updated" /c:"must be replaced" plan.txt

Expected: the ECS resources and the retenti
