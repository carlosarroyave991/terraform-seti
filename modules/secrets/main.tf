# Parameter Store - Variables no sensibles (GRATIS)
resource "aws_ssm_parameter" "db_host" {
  name  = "/${var.environment}/database/host"
  type  = "String"
  value = var.db_host

  tags = {
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

resource "aws_ssm_parameter" "db_port" {
  name  = "/${var.environment}/database/port"
  type  = "String"
  value = var.db_port

  tags = {
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

resource "aws_ssm_parameter" "db_name" {
  name  = "/${var.environment}/database/name"
  type  = "String"
  value = var.db_name

  tags = {
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

resource "aws_ssm_parameter" "db_schema" {
  name  = "/${var.environment}/database/schema"
  type  = "String"
  value = var.db_schema

  tags = {
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

# Secrets Manager - Variables sensibles
resource "aws_secretsmanager_secret" "db_credentials" {
  name                           = "${var.environment}-database-credentials"
  description                    = "Database credentials"
  recovery_window_in_days        = 0
  force_overwrite_replica_secret = true

  tags = {
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

resource "aws_secretsmanager_secret_version" "db_credentials" {
  secret_id = aws_secretsmanager_secret.db_credentials.id
  secret_string = jsonencode({
    username = var.db_username
    password = var.db_password
  })
}

resource "aws_secretsmanager_secret" "jwt_config" {
  name                           = "${var.environment}-jwt-config"
  description                    = "JWT configuration"
  recovery_window_in_days        = 0
  force_overwrite_replica_secret = true

  tags = {
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

resource "aws_secretsmanager_secret_version" "jwt_config" {
  secret_id = aws_secretsmanager_secret.jwt_config.id
  secret_string = jsonencode({
    secret_key    = var.jwt_secret_key
    expiration    = var.jwt_expiration
    refresh_token = var.jwt_refresh_token
  })
}