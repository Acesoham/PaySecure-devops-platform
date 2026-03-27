resource "aws_security_group" "rds" {
  name_prefix = "paysecure-rds-"
  vpc_id      = var.vpc_id

  ingress {
    from_port       = 5432
    to_port         = 5432
    protocol        = "tcp"
    security_groups = [var.eks_security_group_id]
  }

  tags = {
    Name        = "paysecure-rds-sg"
    Environment = var.environment
  }
}

module "db" {
  source  = "terraform-aws-modules/rds/aws"
  version = "6.0.0"

  identifier = var.db_name

  engine               = "postgres"
  engine_version       = "15.3"
  family               = "postgres15"
  major_engine_version = "15"
  instance_class       = "db.t4g.medium"

  allocated_storage     = 20
  max_allocated_storage = 100

  db_name  = "paysecure"
  username = "adminuser"
  port     = 5432

  multi_az               = var.environment == "prod" ? true : false
  db_subnet_group_name   = var.db_subnet_group
  vpc_security_group_ids = [aws_security_group.rds.id]

  maintenance_window      = "Mon:00:00-Mon:03:00"
  backup_window           = "03:00-06:00"
  backup_retention_period = 7

  enabled_cloudwatch_logs_exports = ["postgresql", "upgrade"]

  tags = {
    Environment = var.environment
    Project     = "PaySecure"
  }
}

output "db_instance_endpoint" {
  value = module.db.db_instance_endpoint
}
