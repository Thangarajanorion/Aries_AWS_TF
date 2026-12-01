
C:\terraform\aries-terraform-aep-pgsql\environments\dev>terraform show -no-color aep.tfplan > plan.txt

C:\terraform\aries-terraform-aep-pgsql\environments\dev>findstr /c:"aws_db_instance" /c:"aws_rds_cluster" /c:"aws_route53_record" plan.txt
  # module.rds.aws_db_instance.this will be created
  + resource "aws_db_instance" "this" {

C:\terraform\aries-terraform-aep-pgsql\environments\dev>

