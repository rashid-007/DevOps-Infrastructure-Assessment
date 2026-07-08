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
  description = "cidrs for public subnet"
  type        = list(string)
}
variable "private_subnet_cidrs" {
  description = "cidrs for private subnet"
  type        = list(string)
}
variable "availability_zones" {
  description = "availability zone for subnets"
  type        = list(string)
}











