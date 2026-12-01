Saved the plan to: aep.tfplan

To perform exactly these actions, run the following command to apply:
    terraform apply "aep.tfplan"

C:\terraform\aries-terraform-aep-pgsql\environments\dev>terraform show -no-color aep.tfplan | findstr /c:"will be updated" /c:"must be replaced"
  # module.ecr.aws_ecr_repository.backend will be updated in-place
  # module.ecr.aws_ecr_repository.frontend will be updated in-place

C:\terraform\aries-terraform-aep-pgsql\environments\dev>

