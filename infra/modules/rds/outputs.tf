output "db_instance_id" {
  description = "The id of the RDS instance"
  value       = aws_db_instance.this.id
}
output "db_endpoint" {
  description = "The endpoint of the RDS instance"
  value       = aws_db_instance.this.endpoint
}
output "db_security_group_id" {
  description = "security group of the rds instance"
  value       = aws_security_group.rds.id
}