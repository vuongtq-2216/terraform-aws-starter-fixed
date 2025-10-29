resource "aws_cloudwatch_log_group" "this" {
  name       = var.name
  kms_key_id = var.kms_key_arn
  tags       = var.tags
}
