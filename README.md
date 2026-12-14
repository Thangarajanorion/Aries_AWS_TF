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

TH. In a new cmd window, run this before the Titan commands:

cmd
set PATH=C:\Users\s409387\AppData\Local\Programs\Amazon\AWSCLIV2;%PATH%;C:\terraform
set AWS_PROFILE=aep-aries
aws --version

It should show aws-cli/2.43.3. Then sign in:

cmd
aws sso login --profile aep-aries

After that, the commands from my last message will work (bedrock-runtime, bedrock-agent, bedrock-agent-runtime). You need to run the set lines again in every new cmd window.

So you don't have to type them each time: if you created C:\terraform\env.cmd last week, just run:

cmd
C:\terraform\env.cmd

C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws --version
aws-cli/2.7.32 Python/3.9.11 Windows/10 exe/AMD64 prompt/off

C:\terraform\aries-terraform-aep-pgsql\environments\dev>set PATH=C:\Users\s409387\AppData\Local\Programs\Amazon\AWSCLIV2;%PATH%;C:\terraform

C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws --version
aws-cli/2.43.3 Python/3.14.10 Windows/11 script-exe/AMD64

C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws bedrock-runtime invoke-model --region us-east-2 --model-id amazon.titan-embed-text-v2:0 --body fileb://titan.json --content-type application/json out.json

aws: [ERROR]: An error occurred (ParamValidation): Error parsing parameter '--body': Unable to load paramfile fileb://titan.json: [Errno 2] No such file or directory: 'titan.json'

C:\terraform\aries-terraform-aep-pgsql\environm

set AWS_PROFILE=aep-aries
echo {"inputText":"ARIES test"} > titan.json
aws bedrock-runtime invoke-model --region us-east-2 --model-id amazon.titan-embed-text-v2:0 --body fileb://titan.json --content-type application/json out.json


C:\terraform\aries-terraform-aep-pgsql\environments\dev>echo {"inputText":"ARIES test"} > titan.json

C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws bedrock-runtime invoke-model --region us-east-2 --model-id amazon.titan-embed-text-v2:0 --body fileb://titan.json --content-type application/json out.json

aws: [ERROR]: An error occurred (AccessDeniedException) when calling the InvokeModel operation: User: arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform: bedrock:InvokeModel on resource: arn:aws:bedrock:us-east-2::foundation-model/amazon.titan-embed-text-v2:0 because no identity-based policy allows the bedrock:InvokeModel action

C:\terraform\aries-terraform-aep-pgsql\environ
