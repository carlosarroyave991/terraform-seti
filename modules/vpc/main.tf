# CONFIGURACIÓN SÚPER SIMPLE - Solo VPC por defecto

# VPC por defecto (GRATIS)
data "aws_vpc" "default" {
  default = true
}

# Subnets por defecto
data "aws_subnets" "default" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
}

# Security Group por defecto
data "aws_security_group" "default" {
  name   = "default"
  vpc_id = data.aws_vpc.default.id
}

# Security Group simple - TODO ABIERTO para que funcione
resource "aws_security_group" "simple" {
  name_prefix = "${var.environment}-simple-"
  vpc_id      = data.aws_vpc.default.id
  description = "Security group simple - todo abierto"

  # TODO desde internet
  ingress {
    description = "All traffic from internet"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # TODO hacia internet
  egress {
    description = "All traffic to internet"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "${var.environment}-simple-sg"
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}