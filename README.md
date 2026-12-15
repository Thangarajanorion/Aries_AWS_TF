aws s3 cp "%USERPROFILE%\Downloads\aries-kb-test-document.md" s3://aep-demo-aries-knowledge-bucket/approved-files/aries-kb-test-document.md --region us-east-2


aws s3 ls s3://aep-demo-aries-knowledge-bucket/approved-files/ --region us-east-2
C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws s3 ls s3://aep-demo-aries-knowledge-bucket/approved-files/ --region us-east-2
2026-12-15 12:40:55       1533 aries-kb-test-document.md

C:\terraform\aries-terraform-aep-pgsql
