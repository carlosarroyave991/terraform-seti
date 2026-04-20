variable "environment" {
  description = "Environment name"
  type        = string
}

variable "callback_urls" {
  description = "List of allowed callback URLs"
  type        = list(string)
  default     = ["http://localhost:3000/callback"]
}

variable "logout_urls" {
  description = "List of allowed logout URLs"
  type        = list(string)
  default     = ["http://localhost:3000/logout"]
}

variable "create_domain" {
  description = "Create Cognito domain for Hosted UI"
  type        = bool
  default     = false
}