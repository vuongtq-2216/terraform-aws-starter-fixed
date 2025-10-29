resource "aws_sqs_queue" "this" {
  name                      = var.name
  message_retention_seconds = 345600
  tags                      = var.tags
}
