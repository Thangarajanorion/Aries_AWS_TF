ed = fix needed · Orange = degraded or at risk · Blue = informational · Green = healthy

Platform dependencies
4 errors · 1 info · 3 OK
AI Foundry
An error occurred (ResourceNotFoundException) when calling the Converse operation: Model use case details have not been submitted for this account. Fill out the Anthropic use case details form before using the model. If you have already filled out the form, try again in 15 minutes.
ResourceNotFoundException
Error
Configuration
AZURE_DATA_* partially configured, missing: AZURE_DATA_CLIENT_SECRET
Error
ServiceNow API
Unable to reach ServiceNow. Check the base URL and network connectivity.
ConnectTimeout
Error
email
Could not obtain a Graph token with the AZURE_DATA_* credentials. Check the tenant ID, client ID and client secret.
RuntimeError
Error
Optional integrations · not configured
Not configured or not the active provider, so not tested: Azure AI Search, Azure Storage, AWS OpenSearch, AWS S3, Google Gemini, EasyVista, App Insights, Log Analytics. Nothing to fix unless you intend to use them.
Info
Database
OK
Incident Data Integrity
OK
bedrock
Bedrock reachable in us-east-2 (bedrock:ListFoundationModels not granted to the task role).
OK
Network & DNS
3 errors · 7 OK
Network · Azure Resource Manager
management.azure.com: FAILED at tls — TLS handshake failed (TimeoutError). A middlebox may be dropping or rewriting TLS. [dns 106ms (2 addr, public) · tcp 284ms]
TimeoutError
Error
Network · ServiceNow Egress
oismartsupportdev.service-now.com: FAILED at tls — TLS handshake failed (TimeoutError). A middlebox may be dropping or rewriting TLS. [dns 106ms (1 addr, public) · tcp 288ms]
TimeoutError
Error
Network · Azure AI Search
ops-knowledge.search.windows.net: FAILED at tls — TLS handshake failed (TimeoutError). A middlebox may be dropping or rewriting TLS. Note: the name resolved to a public IP. If this service is meant to be reached through a private endpoint, the private DNS zone is not applying (check zone VNet links and DNS forwarding); if it is public by design, ignore this. [dns 106ms (1 addr, public) · tcp 284ms]
TimeoutError
Error
Network · Runtime & Proxy
AWS ECS · resolvers: 10.203.0.2 · no egress proxy
OK
Network · Identity Provider
login.microsoftonline.com: dns 106ms (16 addr, public) · tcp 284ms · tls 131ms TLSv1.3, cert 91d
OK
Network · Database
aep-demo-aries-db.casy8urznjvo.us-east-2.rds.amazonaws.com: dns 105ms (1 addr, private) · tcp 1ms
OK
Network · AWS STS
sts.us-east-2.amazonaws.com: dns 106ms (2 addr, private) · tcp 85ms · tls 208ms TLSv1.3, cert 93d
OK
Network · AWS Bedrock
bedrock-runtime.us-east-2.amazonaws.com: dns 106ms (2 addr, private) · tcp 284ms · tls 8ms TLSv1.3, cert 179d
OK
Network · Clock Skew
Clock skew 1s.
OK
Network · AWS Identity
Authenticated as assumed-role/aep-demo-aries-ecs-backend-task-role/920d2b107efa446999a2579f7b24b07c via role/default credential chain.
OK
Configuration & encryption
2 errors · 3 info · 1 OK
Encryption Key
ENCRYPTION_SECRET_KEY is set but is not a valid Fernet key (must be 44 characters of URL-safe base64 encoding 32 bytes). Generate one with: python -c "from cryptography.fernet import Fernet; print(Fernet.generate_key().decode())"
ValueError
Error
KB Storage Containers
KB storage is partly configured: the account key is missing. Set both in the KB configuration.
Error
config_database_auth
DB_AUTH_MODE=static: the RDS IAM-managed database is reached with a password stored in DB_URL. Optional hardening: DB_AUTH_MODE=aws_iam removes the stored password (needs a DB-side principal for this app's identity).
advisory
Info
Deployment Settings (env / Key Vault)
FRONTEND_URL is not set — links in emails (approvals, reports, cleanup notices) will not point back to the portal; KB_IMPORT_SCHEDULER_SECRET is not set — the external KB-import scheduler endpoint rejects all calls (only matters if you use it). These are env/Key Vault settings (restart required).
advisory
Info
Action Agent Identity (UAMI)
Not configured. Needed only for Action Agent actions that change Azure resources in service mode. To enable: attach a user-assigned managed identity to this app and set its client id (Admin → Action Agent identity, or ACTION_AGENT_UAMI_CLIENT_ID).
Info
LLM Provider Configuration
Provider 'bedrock', model 'us.anthropic.claude-sonnet-4-6'. All required fields are set (reachability is tested by the AI Foundry/Bedrock/Gemini rows).
OK
Agent Health

Verifies each agent's downstream integration using real LLM calls (3 min timeout).


Run Agent Check
Click “Run Agent Check” to verify each agent's integration.
