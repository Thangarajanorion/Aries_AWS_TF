code:

cmd
findstr /s /n /i "manage_master_user_password master_password random_password" C:\terraform\aries-terraform-aep-pgsql\*.tf

 {"request_id": null, "user_id": null, "correlation_id": null, "chat_id": null}, "host": "ip-10-203-0-47.us-east-2.compute.internal"}
2026-12-09T09:20:23 {"timestamp": "2026-12-09 09:20:23", "level": "DEBUG", "name": "app.migrations", "message": "Skipping template file v000_template.py (not a real migration).", "source": {"module": "migrate", "function": "discover_migrations", "line": 143}, "context": {"request_id": null, "user_id": null, "correlation_id": null, "chat_id": null}, "host": "ip-10-203-0-47.us-east-2.compute.internal"}
2026-12-09T09:20:23 {"timestamp": "2026-12-09 09:20:23", "level": "INFO", "name": "app.migrations", "message": "Released migration advisory lock on schema public.", "source": {"module": "migrate", "function": "run_migrations", "line": 321}, "context": {"request_id": null, "user_id": null, "correlation_id": null, "chat_id": null}, "host": "ip-10-203-0-47.us-east-2.compute.internal"}
2026-12-09T09:20:23 {"timestamp": "2026-12-09 09:20:23", "level": "INFO", "name": "app.migrations", "message": "All migrations completed for schema public.", "source": {"module": "migrate", "function": "run_migrations", "line": 323}, "context": {"request_id": null, "user_id": null, "correlation_id": null, "chat_id": null}, "host": "ip-10-203-0-47.us-east-2.compute.internal"}
2026-12-09T09:20:54 [BOT INBOUND AUTH][DEBUG][STARTUP] module loaded ù _BOT_JWKS_URL=https://login.botframework.com/v1/.well-known/keys AZURE_HOST_TENANT_ID=15f3c881-6b03-4ff6-8559-77bf5177818f AZURE_HOST_CLIENT_ID=833e92de-cf9b-49b5-a847-f639e2bcc6a3 revision=<not set ù not running in ACA?> replica=ip-10-203-0-47.us-east-2.compute.internal

raform-aep-pgsql\*.tfrraform-aep-pgsql\environments\dev>
C:\terraform\aries-terraform-aep-pgsql\modules\rds\main.tf:42:# Manager (manage_master_user_password); it never appears in Terraform.
C:\terraform\aries-terraform-aep-pgsql\modules\rds\main.tf:58:  manage_master_user_password   = true
C:\terraform\aries-terraform-aep-pgsql\modules\secrets\main.tf:5:# itself (manage_master_user_password, see modules/rds).
C:\terraform\aries-terraform-aep-pgsql\modules\secrets\main.tf:11:resource "random_password" "opensearch" {
C:\terraform\aries-terraform-aep-pgsql\modules\secrets\main.tf:27:    password = random_password.opensearch.result

C:\terraform\aries-terraform-aep-pgsql\environments\dev>







C:\Users\s409387>
