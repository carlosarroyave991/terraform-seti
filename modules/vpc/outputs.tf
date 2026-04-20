output "vpc_id" {
  description = "ID de la VPC"
  value       = data.aws_vpc.default.id
}

output "subnet_ids" {
  description = "IDs de las subnets disponibles"
  value       = data.aws_subnets.default.ids
}

output "default_security_group_id" {
  description = "ID del security group por defecto"
  value       = data.aws_security_group.default.id
}

output "simple_security_group_id" {
  description = "ID del security group simple"
  value       = aws_security_group.simple.id
}