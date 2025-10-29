locals {
  name_prefix = "${var.project}-stg"
}

module "kms" {
  source      = "../../modules/kms"
  alias       = "${local.name_prefix}-cmk"
  description = "KMS for ${local.name_prefix}"
  tags        = ({ Environment = "stg", Project = var.project })
}

module "bucket" {
  source        = "../../modules/s3-bucket"
  name          = lower(replace("${local.name_prefix}-data", "_", "-"))
  kms_key_arn   = module.kms.key_arn
  force_destroy = false
  tags          = ({ Environment = "stg", Project = var.project })
}

module "ddb" {
  source = "../../modules/dynamodb"
  name   = "${local.name_prefix}-table"
  attributes = [ { name = "id", type = "S" } ]
  tags   = ({ Environment = "stg", Project = var.project })
}

module "logs" {
  source      = "../../modules/cloudwatch-log-group"
  name        = "/${var.project}/stg/app"
  kms_key_arn = null
  tags        = ({ Environment = "stg", Project = var.project })
}

module "param_example" {
  source = "../../modules/ssm-parameter"
  name   = "/${var.project}/stg/example"
  value  = "hello-stg"
  type   = "String"
  tags   = ({ Environment = "stg", Project = var.project })
}

module "sns" {
  source = "../../modules/sns-topic"
  name   = lower(replace("${local.name_prefix}-topic", "_", "-"))
  tags   = ({ Environment = "stg", Project = var.project })
}

module "sqs" {
  source = "../../modules/sqs-queue"
  name   = lower(replace("${local.name_prefix}-queue", "_", "-"))
  tags   = ({ Environment = "stg", Project = var.project })
}

module "iam_role" {
  source = "../../modules/iam-basic-role"
  name   = lower(replace("${local.name_prefix}-role", "_", "-"))
  inline_policy_json = jsonencode({
    Version = "2012-10-17",
    Statement = [{ Effect = "Allow", Action = ["s3:ListBucket"], Resource = [module.bucket.bucket_arn] }]
  })
  tags = ({ Environment = "stg", Project = var.project })
}
