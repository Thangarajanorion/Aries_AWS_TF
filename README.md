terraform show -no-color ecs.tfplan > ecs-plan.txt
findstr /n /c:"forces replacement" /c:"~ " /c:"+ " /c:"- " ecs-plan.txt
