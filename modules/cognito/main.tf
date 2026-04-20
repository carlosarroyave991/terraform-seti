# Cognito User Pool - FREE TIER
resource "aws_cognito_user_pool" "main" {
  name = "${var.environment}-user-pool-v5"

  lifecycle {
    create_before_destroy = true
  }

  # Atributos que usas en tu microservicio
  schema {
    name                = "email"
    attribute_data_type = "String"
    required            = true
    mutable             = true
  }

  schema {
    name                = "name"
    attribute_data_type = "String"
    required            = true
    mutable             = true
  }

  schema {
    name                = "family_name"
    attribute_data_type = "String"
    required            = true
    mutable             = true
  }

  schema {
    name                = "phone_number"
    attribute_data_type = "String"
    required            = false
    mutable             = true
  }

  schema {
    name                = "birthdate"
    attribute_data_type = "String"
    required            = false
    mutable             = true
  }

  # Custom attribute para DNI
  schema {
    name                     = "dni"
    attribute_data_type      = "String"
    required                 = false
    mutable                  = true
    developer_only_attribute = false
  }

  # Custom attribute para role
  schema {
    name                     = "role"
    attribute_data_type      = "String"
    required                 = false
    mutable                  = true
    developer_only_attribute = false
  }



  # Configuración de login
  username_attributes = ["email"]

  # Políticas de contraseña (mínimas para FREE TIER)
  password_policy {
    minimum_length    = 8
    require_lowercase = true
    require_numbers   = true
    require_symbols   = false
    require_uppercase = false
  }

  # Verificación por email (FREE)
  auto_verified_attributes = ["email"]

  # Configuración de email (FREE - SES sandbox)
  email_configuration {
    email_sending_account = "COGNITO_DEFAULT"
  }

  tags = {
    Name        = "${var.environment}-user-pool"
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

# User Pool Client - Configuración simple
resource "aws_cognito_user_pool_client" "main" {
  name         = "${var.environment}-client"
  user_pool_id = aws_cognito_user_pool.main.id

  # Sin secret para JWT authentication
  generate_secret = false

  # Flows de autenticación - solo nuevos con ALLOW
  explicit_auth_flows = [
    "ALLOW_ADMIN_USER_PASSWORD_AUTH",
    "ALLOW_USER_PASSWORD_AUTH",
    "ALLOW_REFRESH_TOKEN_AUTH"
  ]

  # Atributos completos
  read_attributes  = ["email", "name", "family_name", "phone_number", "birthdate", "custom:dni", "custom:role"]
  write_attributes = ["email", "name", "family_name", "phone_number", "birthdate", "custom:dni", "custom:role"]
}

# User Pool Domain (para Hosted UI - opcional)
resource "aws_cognito_user_pool_domain" "main" {
  count        = var.create_domain ? 1 : 0
  domain       = "${var.environment}-${random_string.domain_suffix.result}"
  user_pool_id = aws_cognito_user_pool.main.id
}

resource "random_string" "domain_suffix" {
  length  = 8
  special = false
  upper   = false
}