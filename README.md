curl -s -o /dev/null -m 10 -w "HTTP %{http_code} in %{time_total}s\n" https://zwf74280.live.dynatrace.com/api/v2/problems || echo "BLOCKED - no connection"


nslookup zwf74280.live.dynatrace.com
