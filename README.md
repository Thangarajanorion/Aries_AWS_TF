aws s3 cp "%USERPROFILE%\Downloads\aries-kb-test-document.md" s3://aep-demo-aries-knowledge-bucket/approved-files/aries-kb-test-document.md --region us-east-2


aws s3 ls s3://aep-demo-aries-knowledge-bucket/approved-files/ --region us-east-2
