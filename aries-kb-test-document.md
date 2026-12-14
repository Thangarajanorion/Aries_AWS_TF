# ARIES Knowledge Base Test Document

**Purpose:** This is a test document for the ARIES knowledge base (Amazon Bedrock with Titan Text Embeddings V2). It is used only to check document ingestion and search. It contains no real AEP data and can be deleted after testing.

**Created:** 14-12-2026

---

## 1. Test incident runbook: error code ARX-7319

**Symptom:** The ARIES test service "orchid-sync" stops processing messages and the queue length grows above 500.

**Cause:** The orchid-sync worker loses its connection to the message queue after a network timeout.

**Resolution steps:**
1. Check the orchid-sync service health on the monitoring dashboard.
2. Restart the orchid-sync service.
3. Confirm that the queue length drops below 50 within 10 minutes.
4. If the error returns within 24 hours, raise a ticket with the "Blue Falcon" support team.

## 2. Test escalation contacts

| Level | Team | Response time |
|---|---|---|
| Level 1 | ARIES Operations Desk | 15 minutes |
| Level 2 | Blue Falcon support team | 1 hour |
| Level 3 | ARIES Platform Engineering | 4 hours |

## 3. Test maintenance window

The ARIES test environment has a weekly maintenance window every **Sunday from 02:00 to 04:00 IST**. During this window, the orchid-sync service may be unavailable.

## 4. Test FAQ

**Q: What is the codename of the ARIES test release?**
A: The ARIES test release codename is "Silver Lantern".

**Q: How long are test incident records kept?**
A: Test incident records are kept for 90 days, then deleted automatically.

C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws bedrock-agent list-data-sources --region us-east-2 --knowledge-base-id JPAYT4GPBD --query "dataSourceSummaries[].[dataSourceId,name,status]" --output table

aws: [ERROR]: An error occurred (AccessDeniedException) when calling the ListDataSources operation: User: arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform: bedrock:ListDataSources on resource: arn:aws:bedrock:us-east-2:387340471575:knowledge-base/JPAYT4GPBD because no identity-based policy allows the bedrock:ListDataSources action

C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws s3 cp "%USERPROFILE%\Downloads\aries-kb-test-document.md" s3://aep-demo-aries-knowledge-bucket/aries-kb-test-document.md --region us-east-2

aws: [ERROR]: The user-provided path C:\Users\s409387\Downloads\aries-kb-test-document.md does not exist.

C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws s3 cp "%USERPROFILE%\Downloads\aries-kb-test-document.md" s3://aep-demo-aries-knowledge-bucket/aries-kb-test-document.md --region us-east-2
upload: ..\..\..\..\Users\s409387\Downloads\aries-kb-test-document.md to s3://aep-demo-aries-knowledge-bucket/aries-kb-test-document.md

C:\terraform\aries-terraform-aep-pgsql\environments\dev>
C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws s3 cp "%USERPROFILE%\Downloads\aries-kb-test-document.md" s3://aep-demo-aries-knowledge-bucket/aries-kb-test-document.md --region us-east-2

aws: [ERROR]: The user-provided path C:\Users\s409387\Downloads\aries-kb-test-document.md does not exist.

C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws s3 cp "%USERPROFILE%\Downloads\aries-kb-test-document.md" s3://aep-demo-aries-knowledge-bucket/aries-kb-test-document.md --region us-east-2
upload: ..\..\..\..\Users\s409387\Downloads\aries-kb-test-document.md to s3://aep-demo-aries-knowledge-bucket/aries-kb-test-document.md

C:\terraform\aries-terraform-aep-pgsql\environments\dev>




