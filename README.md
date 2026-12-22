nslookup zwf74280.live.dynatrace.com
curl -sS -o /dev/null -w "HTTP %{http_code}  connect %{time_connect}s\n" --max-time 15 https://zwf74280.live.dynatrace.com/api/v2/problems
