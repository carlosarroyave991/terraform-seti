output "parameter_arns" {
  description = "ARNs of Parameter Store parameters"
  value = {
    db_host   = aws_ssm_parameter.db_host.arn
    db_port   = aws_ssm_parameter.db_port.arn
    db_name   = aws_ssm_parameter.db_name.arn
    db_schema = aws_ssm_parameter.db_schema.arn
  }
}

output "secret_arns" {
  description = "ARNs of Secrets Manager secrets"
  value = {
    db_credentials = aws_secretsmanager_secret.db_credentials.arn
    jwt_config     = aws_secretsmanager_secret.jwt_config.arn
  }
}