Platform dependencies
5 errors · 1 info · 6 OK
Configuration
AZURE_DATA_* partially configured, missing: AZURE_DATA_CLIENT_SECRET
Error
ServiceNow API
Unable to reach ServiceNow. Check the base URL and network connectivity.
ConnectTimeout
Error
app_insights
Error probing App Insights resources.
ClientAuthenticationError
Error
log_analytics
Error probing Log Analytics workspaces.
ClientAuthenticationError
Error
email
Could not obtain a Graph token with the AZURE_DATA_* credentials. Check the tenant ID, client ID and client secret.
RuntimeError
Error
Optional integrations · not configured
Not configured or not the active provider, so not tested: Azure AI Search, Azure Storage, Google Gemini, EasyVista. Nothing to fix unless you intend to use them.
Info
Database
OK
AI Foundry
AI Foundry responded successfully.
OK
Incident Data Integrity
OK
opensearch
OK
s3
OK
bedrock
Bedrock reachable in us-east-2 (bedrock:ListFoundationModels not granted to the task role).
OK
Network & DNS
3 errors · 9 OK
Network · Azure Resource Manager
management.azure.com: FAILED at tls — TLS handshake failed (TimeoutError). A middlebox may be dropping or rewriting TLS. [dns 103ms (2 addr, public) · tcp 288ms]
TimeoutError
Error
Network · ServiceNow Egress
oismartsupportdev.service-now.com: FAILED at tls — TLS handshake failed (TimeoutError). A middlebox may be dropping or rewriting TLS. [dns 103ms (1 addr, public) · tcp 289ms]
TimeoutError
Error
Network · Azure AI Search
ops-knowledge.search.windows.net: FAILED at tls — TLS handshake failed (TimeoutError). A middlebox may be dropping or rewriting TLS. Note: the name resolved to a public IP. If this service is meant to be reached through a private endpoint, the private DNS zone is not applying (check zone VNet links and DNS forwarding); if it is public by design, ignore this. [dns 104ms (1 addr, public) · tcp 288ms]
TimeoutError
Error
Network · Runtime & Proxy
AWS ECS · resolvers: 10.203.0.2 · no egress proxy
OK
Network · Identity Provider
login.microsoftonline.com: dns 103ms (16 addr, public) · tcp 289ms · tls 149ms TLSv1.3, cert 90d
OK
Network · Database
aep-demo-aries-db.casy8urznjvo.us-east-2.rds.amazonaws.com: dns 103ms (1 addr, private) · tcp 5ms
OK
Network · AWS STS
sts.us-east-2.amazonaws.com: dns 103ms (2 addr, private) · tcp 5ms · tls 291ms TLSv1.3, cert 92d
OK
Network · AWS Bedrock
bedrock-runtime.us-east-2.amazonaws.com: dns 103ms (2 addr, private) · tcp 285ms · tls 14ms TLSv1.3, cert 178d
OK
Network · AWS S3
s3.us-east-2.amazonaws.com: dns 104ms (2 addr, private) · tcp 283ms · tls 14ms TLSv1.3, cert 58d
OK
Network · AWS OpenSearch
0r09ws8b3k6na7y663cj.us-east-2.aoss.amazonaws.com: dns 103ms (3 addr, private) · tcp 283ms · tls 13ms TLSv1.3, cert 157d
OK
Network · Clock Skew
Clock skew 1s.
OK
Network · AWS Identity
Authenticated as assumed-role/aep-demo-aries-ecs-backend-task-role/26a35934ada94b00aaf9c0de79b234de via role/default credential chain.
OK
Configuration & encryption
3 info · 2 OK
config_database_auth
DB_AUTH_MODE=static: the RDS IAM-managed database is reached with a password stored in DB_URL. Optional hardening: DB_AUTH_MODE=aws_iam removes the stored password (needs a DB-side principal for this app's identity).
advisory
Info
Deployment Settings (env / Key Vault)
KB_IMPORT_SCHEDULER_SECRET is not set — the external KB-import scheduler endpoint rejects all calls (only matters if you use it). These are env/Key Vault settings (restart required).
advisory
Info
Action Agent Identity (UAMI)
Not configured. Needed only for Action Agent actions that change Azure resources in service mode. To enable: attach a user-assigned managed identity to this app and set its client id (Admin → Action Agent identity, or ACTION_AGENT_UAMI_CLIENT_ID).
Info
Encryption Key
Key is valid; 1 stored credential(s) across 1 column(s) all decrypt.
OK
LLM Provider Configuration
Provider 'bedrock', model 'us.openai.gpt-5.6-terra'. All required fields are set (reachability is tested by the AI Foundry/Bedrock/Gemini rows).
OK
