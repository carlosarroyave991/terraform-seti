# CloudWatch Module - Log Group
resource "aws_cloudwatch_log_group" "app_logs" {
  name              = "${var.environment}-${var.service_name}-logs"
  retention_in_days = var.log_retention_days

  tags = {
    Name        = "${var.environment}-${var.service_name}-logs"
    Environment = var.environment
    Service     = var.service_name
    ManagedBy   = "Terraform"
  }
}