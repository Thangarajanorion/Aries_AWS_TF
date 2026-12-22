$ curl -s -o /dev/null -m 10 -w "HTTP %{http_code} in %{time_total}s\n" https://zwf74280.live.dynatrace.com/api/v2/problems || echo "BLOCKED - no connection"
HTTP 000 in 10.002578s
BLOCKED - no connection
