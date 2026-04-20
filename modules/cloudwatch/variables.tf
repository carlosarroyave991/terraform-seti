variable "environment" {
  description = "Environment name"
  type        = string
}

variable "service_name" {
  description = "Service name for log group"
  type        = string
  default     = "user"
}

variable "log_retention_days" {
  description = "Log retention period in days"
  type        = number
  default     = 7 # 7 días para mantener costos bajos
}