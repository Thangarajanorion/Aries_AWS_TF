und it:

cmd
more +36 ecs-plan.txt | findstr /n "name value ENVIRONMENT"
findstr /n "ENVIRONMENT" C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf

If an old value such as development was removed nearby, or if ENVIRONMENT appears twice in main.tf, send it to me.
