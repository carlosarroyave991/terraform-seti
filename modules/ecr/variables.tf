variable "repo_name" {
  description = "Nombre del repositorio ECR a crear"
  type        = string
  default     = "users"
}

variable "aws_region" {
  description = "Región AWS donde se crearán los repos"
  type        = string
}
