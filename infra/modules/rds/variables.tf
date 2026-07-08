variable "project_name" {
  description = "used for naming resources"
  type        = string
}
variable "environment" {
  description = "deployment environment"
  type        = string
}
variable "vpc_id" {
  description = "vpc id where rds will be deployed"
  type        = string
}
variable "private_subnet_ids" {
  description = "private subnet ids for DB instance group"
  type        = list(string)
}
variable "ecs_security_group_id" {
  description = "security group id of the ecs service"
  type        = string
}
variable "db_engine" {
  description = "database engine to be used"
  type        = string
}
variable "db_name" {
  description = "database name"
  type        = string
}
variable "db_username" {
  description = "database administrator username"
  type        = string
}
variable "db_password" {
  description = "database administrator password"
  type        = string
}
variable "db_instance_class" {
  description = "database instance class"
  type        = string
}
variable "allocated_storage" {
  description = "allocated database storage (GB)"
  type        = number
}
variable "backup_retention_period" {
  description = "backup retention period in days"
  type        = number
}
variable "deletion_protection" {
  description = "enable deletion protection"
  type        = bool
}
