$ ./guru_create_osi_pipelines.sh
Security group: sg-0c7143f75f361d726
== Validating
true
true
== Creating aep-demo-aries-knowledge
aep-demo-aries-knowledge        CREATING
== Creating aep-demo-aries-incidents
aep-demo-aries-incidents        CREATING
== Data access for the pipeline role
aries-osi-pipeline
== Done. Pipelines take about 10-15 minutes to become ACTIVE:
aws osis list-pipelines --query "Pipelines[].[PipelineName,Status]" --output table
~ $
