output "vpc_id" {
  description = "The id of the vpc"
  value       = aws_vpc.this.id
}
output "public_subnet_ids" {
  description = "Id of public subnets"
  value       = aws_subnet.public[*].id
}
output "private_subnet_ids" {
  description = "ids of private subnets"
  value       = aws_subnet.private[*].id
}