output "alb_dns_name" {
  description = "DNS name of the Application Load Balancer"

  value = module.ecs.alb_dns_name
}

output "ecs_cluster_id" {
  description = "ECS Cluster ID"

  value = module.ecs.cluster_id
}

output "ecs_service_name" {
  description = "ECS Service name"

  value = module.ecs.service_name
}

output "rds_endpoint" {
  description = "RDS endpoint"

  value = module.rds.db_endpoint
}

output "vpc_id" {
  description = "VPC ID"

  value = module.network.vpc_id
}