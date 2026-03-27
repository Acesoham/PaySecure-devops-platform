resource "aws_kms_key" "paysecure" {
  description             = "KMS key for PaySecure encryption at rest"
  deletion_window_in_days = 7
  enable_key_rotation     = true

  tags = {
    Name        = "paysecure-kms"
    Environment = var.environment
  }
}

resource "aws_kms_alias" "paysecure" {
  name          = "alias/paysecure"
  target_key_id = aws_kms_key.paysecure.key_id
}

variable "environment" {
  description = "Environment name"
  type        = string
}

output "kms_key_arn" {
  value = aws_kms_key.paysecure.arn
}
