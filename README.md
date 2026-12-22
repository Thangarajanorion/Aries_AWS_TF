C:\terraform\aries-terraform-aep-pgsql\environments\dev>nslookup zwf74280.live.dynatrace.com
Server:  dns1-anycast.aepsc.com
Address:  10.1.10.1

Non-authoritative answer:
Name:    zwf74280-1.live.dynatrace.com
Addresses:  3.81.176.47
          52.73.73.123
          54.81.227.132
Aliases:  zwf74280.live.dynatrace.com


C:\terraform\aries-terraform-aep-pgsql\environments\dev>curl -sS -o /dev/null -w "HTTP %{http_code}  connect %{time_connect}s\n" --max-time 15 https://zwf74280.live.dynatrace.com/api/v2/problems
curl: (23) client returned ERROR on write of 67 bytes
HTTP 401  connect 0.033272s

C:\terraform\aries-terraform-aep-pgsql\environments\dev>



