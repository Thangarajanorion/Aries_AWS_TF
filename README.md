aws bedrock-agent list-data-sources --region us-east-2 --knowledge-base-id JPAYT4GPBD --query "dataSourceSummaries[].[dataSourceId,name,status]" --output table


e data source reads only one folder. You also need its ID for step 3:

cmd
aws bedrock-agent list-data-sources --region us-east-2 --knowledge-base-id JPAYT4GPBD --query "dataSourceSummaries[].[dataSourceId,name,status]" --output table

aws bedrock-agent get-data-source --region us-east-2 --knowledge-base-id JPAYT4GPBD --data-source-id <DATA_SOURCE_ID> --query "dataSource.dataSourceConfiguration.s3Configuration" --output json

If the output shows inclusionPrefixes (for example ["docs/"]), upload the file into that folder. If it doesn't, upload it to the root of the bucket.

2. Upload the test document. Change the folder path if you saved it somewhere else:

cmd
aws s3 cp "%USERPROFILE%\Downloads\aries-kb-test-document.md" s3://aep-demo-aries-knowledge-bucket/aries-kb-test-document.md --region us-east-2

If there's a prefix, add it to the path: s3://aep-demo-aries-knowledge-bucket/docs/aries-kb-test-document.md

3. Run the ingestion and check it:

cmd
aws bedrock-agent start-ingestion-job --region us-east-2 --knowledge-base-id JPAYT4GPBD --data-source-id <DATA_SOURCE_ID> --query "ingestionJob.ingestionJobId" --output text

aws bedrock-agent get-ingestion-job --region us-east-2 --knowledge-base-id JPAYT4GPBD --data-source-id <DATA_SOURCE_ID> --ingestion-job-id <JOB_ID> --query "ingestionJob.[status,statistics]" --output json

Run the second command every minute or so until it shows COMPLETE. Check that numberOfNewDocumentsIndexed is 1 and numberOfDocumentsFailed is 0.

4. Test the search:

cmd
aws bedrock-agent-runtime retrieve --region us-east-2 --knowledge-base-id JPAYT4GPBD --retrieval-query "{\"text\":\"How do I fix error ARX-7319?\"}" --query "retrievalResults[0].content.text" --output text

It passes if the answer mentions restarting the orchid-sync service. You can also ask "What is the codename of the ARIES test release?" and you should get back Silver Lantern.

After the test: when the real documents are ready, delete the test file and run the ingestion again, so it doesn't stay in the knowledge base:

cmd
aws s3 rm s3://aep-demo-aries-knowledge-bucket/aries-kb-test-document.md --region us-east-2

C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws bedrock-agent list-data-sources --region us-east-2 --knowledge-base-id JPAYT4GPBD --query "dataSourceSummaries[].[dataSourceId,name,status]" --output table

aws: [ERROR]: An error occurred (AccessDeniedException) when calling the ListDataSources operation: User: arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform: bedrock:ListDataSources on resource: arn:aws:bedrock:us-east-2:387340471575:knowledge-base/JPAYT4GPBD because no identity-based policy allows the bedrock:ListDataSources action

C:\terraform\aries-terraform-aep-pgsql\environments\dev>



aws s3 cp "%USERPROFILE%\Downloads\aries-kb-test-document.md" s3://aep-demo-aries-knowledge-bucket/aries-kb-test-document.md --region us-east-2


