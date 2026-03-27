variable "db_name" {
  description = "Name of the database"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID"
  type        = string
}

variable "database_subnets" {
  description = "List of database subnets"
  type        = list(string)
}

variable "db_subnet_group" {
  description = "Database subnet group name"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "eks_security_group_id" {
  description = "Security group ID of the EKS cluster to allow access to RDS"
  type        = string
}
