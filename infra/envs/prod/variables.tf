variable "aws_region" {
  description = "aws regions where resources will be managed"
  type        = string
}
variable "project_name" {
  description = "project name used for naming resources"
  type        = string
}
variable "environment" {
  description = "Deployment environment"
  type        = string
}
variable "vpc_cidr" {
  description = "cidr block for the VPC"
  type        = string
}
variable "public_subnet_cidrs" {
  description = "cidrs for public subnets"
  type        = list(string)
}
variable "private_subnet_cidrs" {
  description = "cidrs for private subnet"
  type        = list(string)
}
variable "availability_zones" {
  description = "availability zones used by vpc"
  type        = list(string)
}
variable "container_image" {
  description = "docker image for the ecs task"
  type        = string
}
variable "ecs_desired_count" {
  description = "number of ecs tasks to run"
  type        = number
}
variable "db_name" {
  description = "database name"
  type        = string
}
variable "db_engine" {
  description = "database engine"
  type        = string
}
variable "db_username" {
  description = "database administrator username"
  type        = string
}
variable "db_password" {
  description = "database administrator password"
  type        = string
  sensitive   = true
}
variable "db_instance_class" {
  description = "RDS instance class"
  type        = string
}
variable "allocated_storage" {
  description = "allocated database storage (GB)"
  type        = number
}
variable "backup_retention_period" {
  description = "number of days to retain database backups"
  type        = number
}
variable "deletion_protection" {
  description = "enable deletion_protection for the database"
  type        = bool
}
variable "task_cpu" {
  description = "CPU units for the ECS task"
  type        = string
}

variable "task_memory" {
  description = "Memory (MiB) for the ECS task"
  type        = string
}










