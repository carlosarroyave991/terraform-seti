variable "environment" {
  description = "Environment name"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID where ALB will be created"
  type        = string
}

variable "subnet_ids" {
  description = "List of subnet IDs for ALB"
  type        = list(string)
}

variable "services" {
  description = "Servicios a exponer por ALB"
  type = map(object({
    container_port = number
    path_pattern   = string
    health_path    = string
    priority       = number
    repo_name      = string
    cpu            = number
    memory         = number
    environment    = map(string)
  }))
}

variable "enable_deletion_protection" {
  description = "Enable deletion protection for ALB"
  type        = bool
  default     = false
}

variable "alb_security_group_id" {
  description = "Security group ID for ALB"
  type        = string
}