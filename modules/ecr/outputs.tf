output "repository_url" {
  description = "URL del repositorio ECR creado"
  value       = aws_ecr_repository.repo.repository_url
}

output "repository_arn" {
  description = "ARN del repositorio ECR"
  value       = aws_ecr_repository.repo.arn
}

output "registry_id" {
  description = "ID del registro ECR"
  value       = aws_ecr_repository.repo.registry_id
}

output "registry_url" {
  description = "URL base del registro ECR"
  value       = "${aws_ecr_repository.repo.registry_id}.dkr.ecr.${var.aws_region}.amazonaws.com"
}