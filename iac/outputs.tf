output "cluster_endpoint" {
  description = "EKS cluster endpoint"
  value       = module.eks.cluster_endpoint
}

output "cluster_security_group_id" {
  description = "Security group ID attached to the cluster"
  value       = module.eks.cluster_security_group_id
}

output "node_group_arns" {
  description = "ARNs of the node groups"
  value       = [for ng in module.eks.node_groups : ng.arn]
}
