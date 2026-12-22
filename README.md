C:\terraform\aries-terraform-aep-pgsql\environments\dev>cd C:\terraform\aries-terraform-aep-pgsql

C:\terraform\aries-terraform-aep-pgsql>findstr /s /i /m "osi_scheduler osis:StartPipeline aws_scheduler_schedule" *.tf
environments\dev\main.tf
modules\osi_scheduler\main.tf

C:\terraform\aries-terraform-aep-pgsql>aws lambda get-function-configuration --region us-east-2 --function-name aep-demo-aries-osi-scheduler --query "[Runtime,Role,Environment.Variables]" --output json
[
    "python3.12",
    "arn:aws:iam::387340471575:role/aep-demo-aries-osi-scheduler-lambda",
    {
        "BASE_RUN_MINUTES": "15",
        "STATE_PREFIX": "/aep-demo-aries/osi-scheduler",
        "MAX_RUN_MINUTES": "120",
        "SECONDS_PER_OBJECT": "3",
        "PIPELINES": "[{\"bucket\":\"aep-demo-aries-incidents-bucket\",\"exclude_suffixes\":[\".pdf\",\".md\"],\"name\":\"aep-demo-aries-incidents\",\"prefixes\":[\"approved-incidents/\"],\"sub_pipeline\":\"incidents-approved-pipeline\"},{\"bucket\":\"aep-demo-aries-knowledge-bucket\",\"exclude_suffixes\":[\".pdf\",\".md\"],\"name\":\"aep-demo-aries-knowledge\",\"prefixes\":[\"approved-files/\"],\"sub_pipeline\":\"knowledge-approved-pipeline\"}]",
        "MIN_ACTIVE_MINUTES": "7",
        "IDLE_MINUTES": "12"
    }
]


C:\terraform\aries-terraform-aep-pgsql>aws scheduler list-schedules --region us-east-2 --query "Schedules[?contains(Name,'aries')].[Name,State]" --output table
-------------------------------------------------------
|                    ListSchedules                    |
+------------------------------------------+----------+
|  aep-demo-aries-osi-scheduler-reconcile  |  ENABLED |
|  aep-demo-aries-osi-scheduler-start      |  ENABLED |
+------------------------------------------+----------+


C:\terraform\aries-terraform-aep-p
