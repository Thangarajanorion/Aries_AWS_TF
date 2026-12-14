aws logs tail /ecs/aep-demo-aries-backend --region us-east-2 --since 15m --format short --filter-pattern "?bedrock ?Bedrock ?llm ?LLM ?provider ?Provider ?Converse ?botocore"


aws logs tail /ecs/aep-demo-aries-backend --region us-east-2 --since 1m --follow --format short --filter-pattern "?bedrock ?Bedrock ?llm ?LLM ?provider ?Provider ?Converse ?botocore"


Ask the copilot	Expected answer
How do I fix error ARX-7319?	Check the orchid-sync health on the dashboard, restart the orchid-sync service, and confirm the queue drops below 50 within 10 minutes. If it comes back within 24 hours, raise a ticket with the Blue Falcon team
What causes error ARX-7319?	The orchid-sync worker loses its connection to the message queue after a network timeout
Who is the Level 2 support team, and what is their response time?	The Blue Falcon support team, 1 hour
When is the maintenance window for the ARIES test environment?	Every Sunday, 02:00–04:00 IST
What is the codename of the ARIES test release?	Silver Lantern
How long are test incident records kept?	90 days, then deleted automatically
