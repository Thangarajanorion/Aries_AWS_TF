"How do I fix error ARX-7319?"

cd C:\terraform\aries-terraform-aep-pgsql
findstr /s /i /m "osi_scheduler osis:StartPipeline aws_scheduler_schedule" *.tf

aws lambda get-function-configuration --region us-east-2 --function-name aep-demo-aries-osi-scheduler --query "[Runtime,Role,Environment.Variables]" --output json

aws scheduler list-schedules --region us-east-2 --query "Schedules[?contains(Name,'aries')].[Name,State]" --output table
