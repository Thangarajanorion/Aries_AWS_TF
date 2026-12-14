Model ID
The model ID as shown in the AWS Bedrock console.

anthropic.claude-sonnet-4-5-20251001
Default for AWS Bedrock:
anthropic.claude-sonnet-4-5-20251001

Mini Model Optional
A cheaper model used for peripheral tasks (titles, follow-ups, resolution quality). Reuses the provider, endpoint, and credentials above — set the deployment / model ID only. Leave blank to reuse the main model.

anthropic.claude-haiku-…
Connection
Optional — leave blank to use the server's environment configuration.

Region
us-east-2
Request Timeouts
How long the server waits on the provider’s API before giving up. The read timeout must cover the model’s full generation time — large multi-agent runs (and extended thinking) can take several minutes, so the default is generous. Applies to all providers.

Read timeout (seconds)
900
30–3600s · default
900

Connect timeout (seconds)
10
1–120s · default
10

Streaming Mode
Native (default) reads Bedrock’s response token-by-token (converse_stream), so a long generation never trips a single read timeout — recommended for large agent runs. Simulated is the original behaviour (one blocking call): switch back here instantly if native streaming ever misbehaves. Only affects AWS Bedrock; Azure and Google always stream natively.

Simulated (fallback)
Native converse_stream (default)
Named Models
Model Bindings
Named Models Optional
Two kinds. LLM models reuse the provider, endpoint, and credentials above — only the deployment / model ID differs. System One models are small, fast decision models (e.g. Laya) hosted at their own endpoint. Bind a site to one by name; each site only offers the kinds it supports. The builtins main and mini always exist and aren't listed here.


Add Model
No named models yet. Add one to bind it to a site
