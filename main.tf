dir C:\terraform\aries-terraform-aep-pgsql\modules\iam\backend_s3*


ren C:\terraform\aries-terraform-aep-pgsql\modules\iam\backend_s3.tf.txt backend_s3.tf

cd C:\terraform\aries-terraform-aep-pgsql\environments\dev
del iam.tfplan
terraform validate
terraform plan -var-file=aep.tfvars -target=module.iam -out=iam.tfplan
terraform show -no-color iam.tfplan | findstr /c:"will be" /c:"must be replaced" /c:"Plan:"

Saved the plan to: iam.tfplan

To perform exactly these actions, run the following command to apply:
    terraform apply "iam.tfplan"

C:\terraform\aries-terraform-aep-pgsql\environments\dev>terraform show -no-color iam.tfplan | findstr /c:"will be" /c:"must be replaced" /c:"Plan:"
  # module.iam.aws_iam_role_policy.backend_s3 will be created
  # module.iam.aws_iam_role_policy_attachment.backend_s3_attach will be destroyed
  # module.iam.aws_iam_role_policy_attachment.frontend_s3_attach will be destroyed
Plan: 1 to add, 0 to change, 2 to destroy.

C:\terraform\aries-terraform-a
terraform apply iam.tfplan
