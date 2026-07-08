output "cluster_id" {
  description = "The ECS Cluster ID"
  value       = aws_ecs_cluster.this.id
}

output "service_name" {
  description = "The ECS Service name"
  value       = aws_ecs_service.this.name
}

output "security_group_id" {
  description = "The ECS Security Group ID"
  value       = aws_security_group.ecs.id
}

output "alb_dns_name" {
  description = "DNS name of the Application Load Balancer"
  value       = aws_lb.this.dns_name
}