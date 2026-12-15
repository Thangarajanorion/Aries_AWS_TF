{"error":{"code":403,"message":"Token is missing required scope. Use one of: apiTokens.write (Write API tokens)"}}


C:\terraform\aries-terraform-aep-pgsql\environments\dev>curl -X POST "https://zwf74280.live.dynatrace.com/api/v2/apiTokens" -H "accept: application/json; charset=utf-8" -H "Content-Type: application/json; charset=utf-8" -H "Authorization: Api-Token 2333434343434343434343434343434343434343" -d "{\"name\":\"Aries_Integration_Token\",\"scopes\":[\"problems.read\",\"events.read\",\"entities.read\",\"metrics.read\",\"logs.read\",\"slo.read\",\"settings.read\",\"distributedTrace.read\",\"traces.lookup\",\"unifiedAnalysis.read\"],\"expirationDate\":\"2027-04-01T03:59:59.999Z\"}"
{"error":{"code":403,"message":"Token is missing required scope. Use one of: apiTokens.write (Write API tokens)"}}
C:\terraform\aries-terraform-aep-pgsql\environments\dev>
