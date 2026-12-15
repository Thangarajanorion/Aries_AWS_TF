LLM Gateway
Route every LLM call through a central gateway (LiteLLM proxy or AWS AgentCore Gateway). When enabled there is no fallback to the native provider — a gateway failure fails the request.

Status
Disabled by default. Use the same-cloud provider behind the gateway (Azure deployment → Azure OpenAI only).

Disabled — native provider in use
Gateway type
LiteLLM: API-key proxy (Azure or AWS). AgentCore: AWS-managed gateway, authenticated with the server's IAM identity (no keys stored) — AWS deployments only.

LiteLLM proxy
AWS AgentCore Gateway
Gateway URL
AgentCore gateway URL, e.g. https://<gateway-id>.gateway.bedrock-agentcore.eu-north-1.amazonaws.com (no /inference suffix).

https://litellm.internal
AWS region
Region the gateway runs in (used to sign requests), e.g. eu-north-1.

eu-north-1
Target name optional
Gateway target serving the models (default bedrock-runtime). Model ids are sent as target/model.

bedrock-runtime
Test connection
Step-by-step check of the saved configuration: connectivity, credentials, permission, target and configured models. The full test also makes one tiny model call (a few tokens, billable).

 Test connection  Full test (model call)
Last updated by s409387@corp.aepsc.com on Dec 14, 2026, 07:02 PM

