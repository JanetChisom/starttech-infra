output "eks_cluster_name" { value = module.eks.cluster_name }
output "s3_bucket_name" { value = module.storage.s3_bucket_id }
output "ecr_repository_url" { value = module.storage.ecr_repository_url }
output "redis_endpoint" { value = module.database.redis_endpoint }
output "cloudfront_url" { value = "https://${module.cdn.cloudfront_domain_name}" }
output "cloudfront_distribution_id" { value = module.cdn.cloudfront_distribution_id }
