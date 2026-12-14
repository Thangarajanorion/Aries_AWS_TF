aws iam set-default-policy-version --policy-arn arn:aws:iam::198376985252:policy/gts-oiaries-dev-s3-access-policy --version-id v2 --region us-east-2 --no-verify-ssl

cd C:\terraform\aries-terraform-aep-pgsql
findstr /s /n /i "s3:" modules\*.tf
