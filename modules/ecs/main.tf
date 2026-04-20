# ECS Cluster
resource "aws_ecs_cluster" "main" {
  name = "${var.environment}-cluster"

  tags = {
    Name        = "${var.environment}-cluster"
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}



# ECS Task Definitions por microservicio
resource "aws_ecs_task_definition" "app" {
  for_each                 = var.microservices
  family                   = "${var.environment}-${each.key}"
  network_mode             = "awsvpc"
  requires_compatibilities = ["FARGATE"]
  cpu                      = each.value.cpu
  memory                   = each.value.memory
  execution_role_arn       = var.execution_role_arn
  task_role_arn            = var.task_role_arn

  container_definitions = jsonencode([
    {
      name  = each.key
      image = "${var.ecr_repository_urls[each.key]}:latest"

      portMappings = [
        {
          containerPort = each.value.container_port
          protocol      = "tcp"
        }
      ]

      essential = true

      secrets = [
        {
          name      = "DB_HOST"
          valueFrom = var.parameter_arns.db_host
        },
        {
          name      = "DB_PORT"
          valueFrom = var.parameter_arns.db_port
        },
        {
          name      = "DB_NAME"
          valueFrom = var.parameter_arns.db_name
        },
        {
          name      = "DB_SCHEMA"
          valueFrom = var.parameter_arns.db_schema
        },
        {
          name      = "DB_USERNAME"
          valueFrom = "${var.secret_arns.db_credentials}:username::"
        },
        {
          name      = "DB_PASSWORD"
          valueFrom = "${var.secret_arns.db_credentials}:password::"
        },
        {
          name      = "JWT_SECRET_KEY"
          valueFrom = "${var.secret_arns.jwt_config}:secret_key::"
        },
        {
          name      = "JWT_EXPIRATION"
          valueFrom = "${var.secret_arns.jwt_config}:expiration::"
        },
        {
          name      = "JWT_REFRESH_TOKEN"
          valueFrom = "${var.secret_arns.jwt_config}:refresh_token::"
        }
      ]

      environment = concat(
        [
          for k, v in each.value.environment : {
            name  = k
            value = v
          }
        ],
        each.key == "franchise" ? [
          {
            name  = "LOGIN_SERVICE_BASE_URL"
            value = "http://${var.alb_dns_name}/api/auth"
          }
        ] : []
      )

      logConfiguration = {
        logDriver = "awslogs"
        options = {
          "awslogs-group"         = var.log_group_name
          "awslogs-region"        = var.aws_region
          "awslogs-stream-prefix" = "ecs"
        }
      }
    }
  ])

  tags = {
    Name        = "${var.environment}-${each.key}-task"
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

# ECS Services por microservicio
resource "aws_ecs_service" "app" {
  for_each        = var.microservices
  name            = "${var.environment}-${each.key}-service"
  cluster         = aws_ecs_cluster.main.id
  task_definition = aws_ecs_task_definition.app[each.key].arn
  desired_count   = 1
  launch_type     = "FARGATE"

  network_configuration {
    security_groups  = [var.ecs_security_group_id]
    subnets          = var.public_subnet_ids
    assign_public_ip = true
  }

  load_balancer {
    target_group_arn = var.target_group_arns[each.key]
    container_name   = each.key
    container_port   = each.value.container_port
  }

  tags = {
    Name        = "${var.environment}-${each.key}-service"
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}