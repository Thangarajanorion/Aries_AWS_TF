C:\Users\s409387> aws logs tail /ecs/aep-demo-aries-backend --region us-east-2 --since 15m
2026-12-07T18:20:53.372000+00:00 backend/backend/6e702f5b04624dbb9e20eaba9c1ffccb Running pre-app startup tasks...
2026-12-07T18:20:53.372000+00:00 backend/backend/6e702f5b04624dbb9e20eaba9c1ffccb Running database migrations...
2026-12-07T18:20:57.650000+00:00 backend/backend/6e702f5b04624dbb9e20eaba9c1ffccb KEY_VAULT_URL not configured or invalid — Key Vault disabled, using environment variables.
2026-12-07T18:20:57.666000+00:00 backend/backend/6e702f5b04624dbb9e20eaba9c1ffccb Traceback (most recent call last):
2026-12-07T18:20:57.666000+00:00 backend/backend/6e702f5b04624dbb9e20eaba9c1ffccb   File "/app/migrations/migrate.py", line 16, in <module>
2026-12-07T18:20:57.667000+00:00 backend/backend/6e702f5b04624dbb9e20eaba9c1ffccb     from app.helper.database import get_engine, get_schema_bound_engine  # noqa: E402
2026-12-07T18:20:57.667000+00:00 backend/backend/6e702f5b04624dbb9e20eaba9c1ffccb     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
2026-12-07T18:20:57.667000+00:00 backend/backend/6e702f5b04624dbb9e20eaba9c1ffccb   File "/app/app/helper/database.py", line 18, in <module>
2026-12-07T18:20:57.667000+00:00 backend/backend/6e702f5b04624dbb9e20eaba9c1ffccb     from app.core.config import settings
2026-12-07T18:20:57.667000+00:00 backend/backend/6e702f5b04624dbb9e20eaba9c1ffccb   File "/app/app/core/config.py", line 1050, in <module>
2026-12-07T18:20:57.667000+00:00 backend/backend/6e702f5b04624dbb9e20eaba9c1ffccb     settings = _construct_settings()
2026-12-07T18:20:57.667000+00:00 backend/backend/6e702f5b04624dbb9e20eaba9c1ffccb                ^^^^^^^^^^^^^^^^^^^^^
2026-12-07T18:20:57.667000+00:00 backend/backend/6e702f5b04624dbb9e20eaba9c1ffccb   File "/app/app/core/config.py", line 1045, in _construct_settings
2026-12-07T18:20:57.667000+00:00 backend/backend/6e702f5b04624dbb9e20eaba9c1ffccb     raise RuntimeError(
2026-12-07T18:20:57.667000+00:00 backend/backend/6e702f5b04624dbb9e20eaba9c1ffccb RuntimeError: Invalid configuration — DB_URL: Value error, DB_URL has an invalid port
2026-12-07T18:21:08.987000+00:00 backend/backend/bbbd33e09bc54b7599caa42aae580355 Running pre-app startup tasks...
2026-12-07T18:21:08.987000+00:00 backend/backend/bbbd33e09bc54b7599caa42aae580355 Running database migrations...
2026-12-07T18:21:17.203000+00:00 backend/backend/bbbd33e09bc54b7599caa42aae580355 KEY_VAULT_URL not configured or invalid — Key Vault disabled, using environment variables.
2026-12-07T18:21:17.265000+00:00 backend/backend/bbbd33e09bc54b7599caa42aae580355 Traceback (most recent call last):
2026-12-07T18:21:17.265000+00:00 backend/backend/bbbd33e09bc54b7599caa42aae580355   File "/app/migrations/migrate.py", line 16, in <module>
2026-12-07T18:21:17.266000+00:00 backend/backend/bbbd33e09bc54b7599caa42aae580355     from app.helper.database import get_engine, get_schema_bound_engine  # noqa: E402
2026-12-07T18:21:17.266000+00:00 backend/backend/bbbd33e09bc54b7599caa42aae580355     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
2026-12-07T18:21:17.266000+00:00 backend/backend/bbbd33e09bc54b7599caa42aae580355   File "/app/app/helper/database.py", line 18, in <module>
2026-12-07T18:21:17.266000+00:00 backend/backend/bbbd33e09bc54b7599caa42aae580355     from app.core.config import settings
2026-12-07T18:21:17.266000+00:00 backend/backend/bbbd33e09bc54b7599caa42aae580355   File "/app/app/core/config.py", line 1050, in <module>
2026-12-07T18:21:17.266000+00:00 backend/backend/bbbd33e09bc54b7599caa42aae580355     settings = _construct_settings()
2026-12-07T18:21:17.266000+00:00 backend/backend/bbbd33e09bc54b7599caa42aae580355                ^^^^^^^^^^^^^^^^^^^^^
2026-12-07T18:21:17.266000+00:00 backend/backend/bbbd33e09bc54b7599caa42aae580355   File "/app/app/core/config.py", line 1045, in _construct_settings
2026-12-07T18:21:17.267000+00:00 backend/backend/bbbd33e09bc54b7599caa42aae580355     raise RuntimeError(
2026-12-07T18:21:17.267000+00:00 backend/backend/bbbd33e09bc54b7599caa42aae580355 RuntimeError: Invalid configuration — DB_URL: Value error, DB_URL has an invalid port
2026-12-07T18:23:03.167000+00:00 backend/backend/a535eae9defd4ff9acc6ee16af423d89 Running pre-app startup tasks...
2026-12-07T18:23:03.167000+00:00 backend/backend/a535eae9defd4ff9acc6ee16af423d89 Running database migrations...
2026-12-07T18:23:12.173000+00:00 backend/backend/a535eae9defd4ff9acc6ee16af423d89 KEY_VAULT_URL not configured or invalid — Key Vault disabled, using environment variables.
2026-12-07T18:23:12.208000+00:00 backend/backend/a535eae9defd4ff9acc6ee16af423d89 Traceback (most recent call last):
2026-12-07T18:23:12.208000+00:00 backend/backend/a535eae9defd4ff9acc6ee16af423d89   File "/app/migrations/migrate.py", line 16, in <module>
2026-12-07T18:23:12.208000+00:00 backend/backend/a535eae9defd4ff9acc6ee16af423d89     from app.helper.database import get_engine, get_schema_bound_engine  # noqa: E402
2026-12-07T18:23:12.208000+00:00 backend/backend/a535eae9defd4ff9acc6ee16af423d89     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
2026-12-07T18:23:12.208000+00:00 backend/backend/a535eae9defd4ff9acc6ee16af423d89   File "/app/app/helper/database.py", line 18, in <module>
2026-12-07T18:23:12.208000+00:00 backend/backend/a535eae9defd4ff9acc6ee16af423d89     from app.core.config import settings
2026-12-07T18:23:12.208000+00:00 backend/backend/a535eae9defd4ff9acc6ee16af423d89   File "/app/app/core/config.py", line 1050, in <module>
2026-12-07T18:23:12.209000+00:00 backend/backend/a535eae9defd4ff9acc6ee16af423d89     settings = _construct_settings()
2026-12-07T18:23:12.209000+00:00 backend/backend/a535eae9defd4ff9acc6ee16af423d89                ^^^^^^^^^^^^^^^^^^^^^
2026-12-07T18:23:12.209000+00:00 backend/backend/a535eae9defd4ff9acc6ee16af423d89   File "/app/app/core/config.py", line 1045, in _construct_settings
2026-12-07T18:23:12.209000+00:00 backend/backend/a535eae9defd4ff9acc6ee16af423d89     raise RuntimeError(
2026-12-07T18:23:12.209000+00:00 backend/backend/a535eae9defd4ff9acc6ee16af423d89 RuntimeError: Invalid configuration — DB_URL: Value error, DB_URL has an invalid port

C:\Users\s409387>for /f %t in ('aws ecs list-tasks --region us-east-2 --cluster aep-demo-aries-cluster --service-name aep-demo-aries-backend --desired-status STOPPED --query "taskArns[0]" --output text') do aws ecs describe-tasks --region us-east-2 --cluster aep-demo-aries-cluster --tasks %t --query "tasks[0].[stoppedReason,containers[0].reason,containers[0].exitCode]" --output text

C:\Users\s409387>aws ecs describe-tasks --region us-east-2 --cluster aep-demo-aries-cluster --tasks arn:aws:ecs:us-east-2:387340471575:task/aep-demo-aries-cluster/6e702f5b04624dbb9e20eaba9c1ffccb --query "tasks[0].[stoppedReason,containers[0].reason,containers[0].exitCode]" --output text
Essential container in task exited      None    1


C:\Users\s409387>
