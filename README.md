
C:\terraform\aries-terraform-aep-pgsql\environments\dev>findstr /n /c:"forces replacement" /c:"~ " /c:"+ " /c:"- " ecs-plan.txt
4:  ~ update in-place
5:-/+ destroy and then create replacement
10:  ~ resource "aws_ecs_service" "backend" {
14:      ~ task_definition                    = "arn:aws:ecs:us-east-2:387340471575:task-definition/aep-demo-aries-backend:2" -> (known after apply)
21:  ~ resource "aws_ecs_service" "frontend" {
22:      ~ health_check_grace_period_seconds  = 0 -> 180
32:-/+ resource "aws_ecs_task_definition" "backend" {
33:      ~ arn                      = "arn:aws:ecs:us-east-2:387340471575:task-definition/aep-demo-aries-backend:2" -> (known after apply)
34:      ~ arn_without_revision     = "arn:aws:ecs:us-east-2:387340471575:task-definition/aep-demo-aries-backend" -> (known after apply)
35:      ~ container_definitions    = jsonencode(
36:          ~ [
37:              ~ {
38:                  ~ environment      = [
44:                      + {
45:                          + name  = "ENVIRONMENT"
46:                          + value = "production"
54:                  - essential        = true
55:                  - mountPoints      = []
57:                  ~ portMappings     = [
58:                      ~ {
59:                          - hostPort      = 8000
63:                  - systemControls   = []
64:                  - volumesFrom      = []
67:            ] # forces replacement
69:      ~ enable_fault_injection   = false -> (known after apply)
70:      ~ id                       = "aep-demo-aries-backend" -> (known after apply)
71:      ~ revision                 = 2 -> (known after apply)
72:      - tags                     = {} -> null

C:\terraform\aries-terraform-aep-pgsql\environment
