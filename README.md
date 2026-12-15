aws logs tail /ecs/aep-demo-aries-backend --region us-east-2 --since 60m --format short --filter-pattern "\"ab86c73a-c5d4-403c-9ef4-1f5c274cea80\""

aws logs tail /ecs/aep-demo-aries-backend --region us-east-2 --since 60m --format short --filter-pattern "?embed ?Embed ?titan ?Titan ?bulk ?Bulk ?dimension ?knn ?chunk ?Chunk"
