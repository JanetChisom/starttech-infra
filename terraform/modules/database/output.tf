output "redis_endpoint" { value = aws_elasticache_cluster.starttech-redis.cache_nodes[0].address }
