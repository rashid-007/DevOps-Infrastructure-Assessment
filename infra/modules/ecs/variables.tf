variable "project_name" {
  description = "name of the project"
  type        = string
}
variable "environment" {
  description = "Deployment environment"
  type        = string
}
variable "vpc_id" {
  description = "VPC ID"
  type        = string
}
variable "public_subnet_ids" {
  description = "id of public subnets for ALB"
  type        = list(string)
}
variable "private_subnet_ids" {
  description = "private subnet ids for ecs tasks"
  type        = list(string)
}
variable "container_image" {
  description = "Docker image for the ECS task"
  type        = string
}
variable "ecs_desired_count" {
  description = "desired number of ECS tasks"
  type        = number
}
variable "aws_region" {
  description = "AWS Region"
  type        = string
}
variable "task_cpu" {
  description = "CPU units for the ECS task"
  type        = string
}

variable "task_memory" {
  description = "Memory (MiB) for the ECS task"
  type        = string
}
