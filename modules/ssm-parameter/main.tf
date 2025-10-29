resource "aws_ssm_parameter" "this" {
  name      = var.name
  value     = var.value
  type      = var.type
  key_id    = var.kms_key_id
  overwrite = var.overwrite
  tier      = "Standard"
  tags      = var.tags
}
