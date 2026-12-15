output "cluster_name" { value = aws_eks_cluster.starttech-cluster.name }
output "cluster_security_group_id" { value = aws_eks_cluster.starttech-cluster.vpc_config[0].cluster_security_group_id }
