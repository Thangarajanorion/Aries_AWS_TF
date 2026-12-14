. Find the collection and its endpoint


aws opensearchserverless list-collections --profile aep-aries --region us-east-2
aws opensearchserverless batch-get-collection --names <COLLECTION_NAME> --query "collectionDetails[].[name,id,collectionEndpoint]" --output table --profile aep-aries --region us-east-2
2. List the indexes in the collection


pip install awscurl
awscurl --service aoss --region us-east-2 --profile aep-aries "https://<COLLECTION_ID>.us-east-2.aoss.amazonaws.com/_cat/indices?v"
This shows the real index names, for example aep-demo-aries-kb-idx and aries-incidents-idx. To see an index's fields, including the date field that retention uses:


awscurl --service aoss --region us-east-2 --profile aep-aries "https://<COLLECTION_ID>.us-east-2.aoss.amazonaws.com/aries-incidents-idx/_mapping"
3. Which index each ingestion pipeline writes to


aws osis list-pipelines --query "Pipelines[].[PipelineName,Status]" --output table --profile aep-aries --region us-east-2
aws osis get-pipeline --pipeline-name <PIPELINE_NAME> --query "Pipeline.PipelineConfigurationBody" --output text --profile aep-aries --region us-east-2
In the pipeline configuration, look for the index: line under sink:, and include_prefix under the S3 source.

4. Which index the knowledge base reads


aws bedrock-agent get-knowledge-base --knowledge-base-id <KNOWLEDGE_BASE_ID> --query "knowledgeBase.storageConfiguration.opensearchServerlessConfiguration" --profile aep-aries --region us-east-2
The output shows collectionArn, vectorIndexName and the field mapping.

Two things may block step 2:

Permissions: your AWS_Sandbox_Developers role has no aoss permissions, and your role also has to be in the collection's data access policy. Without both you'll get 403. AEP can run the commands for you.
Network: if the collection only allows access through a VPC endpoint, awscurl must run from a machine inside the AEP VPC. From outside you'll get 403 or a timeout. Step 1 shows the endpoint, but not whether that restriction applies.
