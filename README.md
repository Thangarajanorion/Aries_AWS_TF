ag changes are in-place updates: nothing is recreated, and the images stay.

Confirm what the 2 changes are:

cmd
terraform show -no-color aep.tfplan | findstr /c:"will be updated" /c:"must be replaced"

Expected: two lines like module.ecr.aws_ecr_repository.… will be updated in-place, and no "must be replaced" lines.

To see exactly what changes in them:

cmd
terraform show -no-color aep.tfplan > plan.txt
findstr /n /c:"will be updated" plan.txt
notepad plan.txt

In Notepad, go to those lines (Ctrl+G, type the line number): under each, the lines starting with ~ show the changes. They should only be tags (tags_all).

Two more quick checks:

cmd
findstr /c:"aws_db_instance" /c:"aws_rds_cluster" /c:"aws_route53_record" plan.txt
aws_db_instance present ✅ (RDS PostgreSQL)
aws_rds_cluster absent ✅
aws_route53_record present ✅ (if it's missing, the DNS record isn't in this version of the code)

If the 2 changes are only tags, and the checks pass, the plan is good to apply:

cmd
aws sso login --profile aep-aries
terraform apply aep.tfplan

(Sign in first, so the session do
