variable "environment" {
  description = "Environment name"
  type        = string
}

# Database variables
variable "db_host" {
  description = "Database host"
  type        = string
}

variable "db_port" {
  description = "Database port"
  type        = string
  default     = "3306"
}

variable "db_name" {
  description = "Database name"
  type        = string
}

variable "db_schema" {
  description = "Database schema"
  type        = string
}

variable "db_username" {
  description = "Database username"
  type        = string
  sensitive   = true
}

variable "db_password" {
  description = "Database password"
  type        = string
  sensitive   = true
}

# JWT variables
variable "jwt_secret_key" {
  description = "JWT secret key"
  type        = string
  sensitive   = true
}

variable "jwt_expiration" {
  description = "JWT expiration"
  type        = string
}

variable "jwt_refresh_token" {
  description = "JWT refresh token expiration"
  type        = string
}
