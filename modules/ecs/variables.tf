variable "environment" {
  description = "Environment name"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID"
  type        = string
}

variable "public_subnet_ids" {
  description = "Public subnet IDs for ALB"
  type        = list(string)
}

variable "private_subnet_ids" {
  description = "Private subnet IDs for ECS tasks"
  type        = list(string)
}

variable "microservices" {
  description = "Definicion de microservicios"
  type = map(object({
    repo_name      = string
    container_port = number
    path_pattern   = string
    health_path    = string
    priority       = number
    cpu            = number
    memory         = number
    environment    = map(string)
  }))
}

variable "ecr_repository_urls" {
  description = "ECR repository URLs por microservicio"
  type        = map(string)
}

variable "execution_role_arn" {
  description = "ECS task execution role ARN"
  type        = string
}

variable "log_group_name" {
  description = "CloudWatch log group name"
  type        = string
}

variable "aws_region" {
  description = "AWS region"
  type        = string
}



variable "database_security_group_id" {
  description = "Database security group ID"
  type        = string
}

variable "ecs_security_group_id" {
  description = "ECS security group ID"
  type        = string
}

variable "target_group_arns" {
  description = "ALB Target Group ARNs por microservicio"
  type        = map(string)
}

variable "alb_security_group_id" {
  description = "ALB Security Group ID"
  type        = string
}

variable "alb_dns_name" {
  description = "ALB DNS name"
  type        = string
}

variable "task_role_arn" {
  description = "ECS Task Role ARN"
  type        = string
}

variable "parameter_arns" {
  description = "Parameter Store ARNs"
  type = object({
    db_host   = string
    db_port   = string
    db_name   = string
    db_schema = string
  })
}

variable "secret_arns" {
  description = "Secrets Manager ARNs"
  type = object({
    db_credentials = string
    jwt_config     = string
  })
}