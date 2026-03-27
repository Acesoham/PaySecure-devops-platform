variable "cluster_name" {
  description = "Name of the EKS cluster"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID where EKS will be deployed"
  type        = string
}

variable "private_subnets" {
  description = "List of private subnets for EKS worker nodes"
  type        = list(string)
}

variable "environment" {
  description = "Environment name"
  type        = string
}
