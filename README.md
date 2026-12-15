nection for Incidents, then run (cmd):

cmd
aws logs tail /ecs/aep-demo-aries-backend --region us-east-2 --since 5m --format short --filter-pattern "?opensearch ?OpenSearch ?aoss ?403 ?Forbidden ?AuthorizationException ?permission"

The wording matters. For example, "User does not have permissions for the requested resource" points to a different cause than a bare "403 Forbidden".

2. Is the OpenSearch IAM policy actually on the backend role in AWS?

Terraform defines it, but let's confirm it's live. You or Guru can run:

cmd
aws iam list-attached-role-policies --role-name aep-demo-aries-ecs-backend-task-role --query "AttachedPolicies[].PolicyName" --output table

✅ The list sh

https://0r09ws8b3k6na7y663cj.us-east-2.aoss.amazonaws.com

OpenSearch Ingestion
Choose how knowledge-base documents are embedded and indexed into OpenSearch.

Deployment type

The kind of AWS OpenSearch backing the cluster endpoint.

Managed domain
Default

A provisioned Amazon OpenSearch Service domain.

Serverless (AOSS)
Serverless

An Amazon OpenSearch Serverless collection (IAM-only).

Connection authentication

Where the OpenSearch cluster lives and how ARIES authenticates to it.

OpenSearch Endpoint URL
https://0r09ws8b3k6na7y663cj.us-east-2.aoss.amazonaws.com
Cluster URL (managed domain or AOSS collection endpoint). Leave blank to fall back to the OPENSEARCH_ENDPOINT environment variable.

IAM (SigV4)
Recommended

SigV4 via the AWS credential chain — no stored secrets.

Basic auth (master user)
Alternative

Not available on OpenSearch Serverless — Serverless authenticates with IAM only.

Ingestion mode

How knowledge-base documents are embedded and indexed.

AWS OpenSearch Ingestion (OSI)
Recommended

Server-side embedding via the AWS OSI pipeline.

In-app pipeline
Fallback

Legacy in-process pipeline (extract → chunk → embed → index).

Query embedding

How the search query is turned into a vector at query time.

Server-side (OpenSearch neural)
Default

OpenSearch embeds the query — needs a search model id.

Client-side (ARIES embeds + kNN)
AOSS

ARIES embeds the query in-process and runs kNN — no model id.

Search model id

The OpenSearch ML model id used to embed queries server-side.

Search model id*
Required in OSI mode with server-side query embedding — the model used for neural query embedding.

Could not list models from OpenSearch — check that OpenSearch is configured and the cluster role has ML Commons read access. Enter the search model id manually. OpenSearch Serverless model listing requires the collection’s data-access policy to grant aoss:DescribeMLResource.
e.g. Iy3dQpcB...search-model-id
Vector field

The document field that holds the embedding vector in the index.

Vector field name*
vector
Must match the field the ingest side writes the embedding to (default vector). Start with a letter, then letters, digits, or underscores only.


