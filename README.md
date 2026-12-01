
C:\terraform\aries-terraform-aep-pgsql\environments\dev>terraform show -no-color aep.tfplan | findstr /c:"will be updated" /c:"must be replaced"
  # module.ecr.aws_ecr_repository.backend will be updated in-place
  # module.ecr.aws_ecr_repository.frontend will be updated in-place

C:\terraform\aries-terraform-aep-pgsql\environments\dev>terraform show -no-color aep.tfplan > plan.txt

C:\terraform\aries-terraform-aep-pgsql\environments\dev>findstr /c:"aws_db_instance" /c:"aws_rds_cluster" /c:"aws_route53_record" plan.txt
  # module.rds.aws_db_instance.this will be created
  + resource "aws_db_instance" "this" {

C:\terraform\aries-terraform-aep-pgsql\environments\dev>

