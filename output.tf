# ECR Outputs
output "ecr_repository_url" {
  description = "The URLs of ECR repositories by microservice"
  value       = { for k, v in module.ecr : k => v.repository_url }
}

# ALB Outputs
output "alb_dns_name" {
  description = "DNS name of the Application Load Balancer"
  value       = module.alb.alb_dns_name
}

output "alb_target_group_arn" {
  description = "ARNs of Target Groups by microservice"
  value       = module.alb.target_group_arns
}

# VPC Outputs
output "vpc_id" {
  description = "ID of the VPC"
  value       = module.vpc.vpc_id
}

# IAM Outputs
output "ecs_execution_role_arn" {
  description = "ARN of ECS execution role"
  value       = module.iam.ecs_execution_role_arn
}
