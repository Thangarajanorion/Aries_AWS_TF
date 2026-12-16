buckets:

cmd
aws s3 ls --region us-east-2 | findstr aries

2. The current IAM file:

cmd
cd C:\terraform\aries-terraform-aep-pgsql\modules\iam
type main.tf

3. Whether the IAM module already knows the bucket names:

cmd
findstr /n /i "bucket" variables.tf
cd ..\..\environments\dev
findstr /n /i "bucket" main.tf aep.tfvars

What I'
