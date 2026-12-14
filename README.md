est Titan with one call

cmd
echo {"inputText":"ARIES test"} > titan.json
aws bedrock-runtime invoke-model --region us-east-2 --model-id amazon.titan-embed-text-v2:0 --body fileb://titan.json --content-type application/json out.json

It worked if out.json contains "embedding": [ ... ].

2. Upload the documents to the knowledge bucket

cmd
aws s3 cp C:\path\to\docs s3://aep-demo-aries-knowledge-bucket/ --recursive --region us-east-2

Ask the dev team (Sandeep) which documents and folder layout ARIES expects, if you don't already have them.

3. Run the first ingestion (sync)

cmd
aws bedrock-agent list-data-sources --region us-east-2 --knowledge-base-id JPAYT4GPBD --query "dataSourceSummaries[].[dataSourceId,name,status]" --output table

aws bedrock-agent start-ingestion-job --region us-east-2 --knowledge-base-id JPAYT4GPBD --data-source-id <DATA_SOURCE_ID> --query "ingestionJob.ingestionJobId" --output text

Check progress until it shows COMPLETE:

cmd
aws bedrock-agent get-ingestion-job --region us-east-2 --knowledge-base-id JPAYT4GPBD --data-source-id <DATA_SOURCE_ID> --ingestion-job-id <JOB_ID> --query "ingestionJob.[status,statistics]" --output json

In the statistics, numberOfDocumentsFailed should be 0. If it isn't, send me the output.

4. Test a knowledge search

cmd
aws bedrock-agent-runtime retrieve --region us-east-2 --knowledge-base-id JPAYT4GPBD --retrieval-query "{\"text\":\"<a question your documents answer>\"}" --query "retrievalResults[0:3].[score,content.text]" --output json

If you get relevant text back, the
