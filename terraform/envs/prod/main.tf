provider "aws" {
  region = var.aws_region
}

terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

module "vpc" {
  source = "../../modules/vpc"

  vpc_name           = "paysecure-prod-vpc"
  vpc_cidr           = "10.0.0.0/16"
  availability_zones = ["us-east-1a", "us-east-1b", "us-east-1c"]
  
  public_subnets   = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
  private_subnets  = ["10.0.10.0/24", "10.0.11.0/24", "10.0.12.0/24"]
  database_subnets = ["10.0.20.0/24", "10.0.21.0/24", "10.0.22.0/24"]
  
  environment = "prod"
}

module "eks" {
  source = "../../modules/eks"

  cluster_name    = "paysecure-prod-eks"
  vpc_id         = module.vpc.vpc_id
  private_subnets = module.vpc.private_subnets
  environment     = "prod"
}

module "database" {
  source = "../../modules/database"

  db_name              = "paysecure-prod-db"
  vpc_id               = module.vpc.vpc_id
  database_subnets     = module.vpc.database_subnets
  db_subnet_group      = module.vpc.database_subnet_group
  environment          = "prod"
  eks_security_group_id = module.eks.node_security_group_id # Need to export this from EKS module or use common security module
}

module "security" {
  source = "../../modules/security"
  environment = "prod"
}

variable "aws_region" {
  default = "us-east-1"
}
