# Configuración del proveedor AWS
terraform {
  required_version = ">= 1.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

# Repositorios ECR por microservicio
module "ecr" {
  for_each = var.microservices
  source   = "./modules/ecr"

  aws_region = var.aws_region
  repo_name  = each.value.repo_name
}

# Modulo VPC
module "vpc" {
  source = "./modules/vpc"

  environment = var.environment
}

# Modulo IAM
module "iam" {
  source      = "./modules/iam"
  environment = var.environment
}

# Modulo CloudWatch
module "cloudwatch" {
  source             = "./modules/cloudwatch"
  environment        = var.environment
  service_name       = "app"
  log_retention_days = 7
}

# Modulo ALB compartido por los microservicios
module "alb" {
  source = "./modules/alb"

  environment           = var.environment
  vpc_id                = module.vpc.vpc_id
  subnet_ids            = module.vpc.subnet_ids
  services              = var.microservices
  alb_security_group_id = module.vpc.simple_security_group_id

  depends_on = [module.vpc]
}

# Modulo RDS
module "rds" {
  source = "./modules/rds"

  environment       = var.environment
  subnet_ids        = module.vpc.subnet_ids
  security_group_id = module.vpc.simple_security_group_id
  db_username       = var.db_username
  db_password       = var.db_password
  db_name           = var.db_name
}

# Modulo ECS para login + franchise
module "ecs" {
  source = "./modules/ecs"

  environment                = var.environment
  vpc_id                     = module.vpc.vpc_id
  public_subnet_ids          = module.vpc.subnet_ids
  private_subnet_ids         = module.vpc.subnet_ids
  microservices              = var.microservices
  ecr_repository_urls        = { for k, v in module.ecr : k => v.repository_url }
  execution_role_arn         = module.iam.ecs_execution_role_arn
  task_role_arn              = module.iam.ecs_task_role_arn
  log_group_name             = module.cloudwatch.log_group_name
  aws_region                 = var.aws_region
  database_security_group_id = module.vpc.simple_security_group_id
  ecs_security_group_id      = module.vpc.simple_security_group_id
  target_group_arns          = module.alb.target_group_arns
  alb_security_group_id      = module.vpc.simple_security_group_id
  alb_dns_name               = module.alb.alb_dns_name
  parameter_arns             = module.secrets.parameter_arns
  secret_arns                = module.secrets.secret_arns

  depends_on = [module.alb, module.iam, module.ecr, module.secrets]
}

# Modulo Secrets (Parameter Store y Secrets Manager)
module "secrets" {
  source = "./modules/secrets"

  environment       = var.environment
  db_host           = split(":", module.rds.db_endpoint)[0]
  db_port           = tostring(module.rds.db_port)
  db_name           = var.db_name
  db_schema         = var.db_schema
  db_username       = var.db_username
  db_password       = var.db_password
  jwt_secret_key    = var.jwt_secret_key
  jwt_expiration    = var.jwt_expiration
  jwt_refresh_token = var.jwt_refresh_token

  depends_on = [module.rds]
}