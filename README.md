aws bedrock list-inference-profiles --region us-east-2 --query "inferenceProfileSummaries[?contains(inferenceProfileId,'sonnet')].[inferenceProfileId,status]" --output table
