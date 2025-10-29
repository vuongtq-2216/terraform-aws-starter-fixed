locals {
  name_prefix = "${var.project}-prod"
}

module "kms" {
  source      = "../../modules/kms"
  alias       = "${local.name_prefix}-cmk"
  description = "KMS for ${local.name_prefix}"
  tags        = ({ Environment = "prod", Project = var.project })
}

module "bucket" {
  source        = "../../modules/s3-bucket"
  name          = lower(replace("${local.name_prefix}-data", "_", "-"))
  kms_key_arn   = module.kms.key_arn
  force_destroy = false
  tags          = ({ Environment = "prod", Project = var.project })
}

module "ddb" {
  source = "../../modules/dynamodb"
  name   = "${local.name_prefix}-table"
  attributes = [ { name = "id", type = "S" } ]
  tags   = ({ Environment = "prod", Project = var.project })
}

module "logs" {
  source      = "../../modules/cloudwatch-log-group"
  name        = "/${var.project}/prod/app"
  kms_key_arn = null
  tags        = ({ Environment = "prod", Project = var.project })
}

module "param_example" {
  source = "../../modules/ssm-parameter"
  name   = "/${var.project}/prod/example"
  value  = "hello-prod"
  type   = "String"
  tags   = ({ Environment = "prod", Project = var.project })
}

module "sns" {
  source = "../../modules/sns-topic"
  name   = lower(replace("${local.name_prefix}-topic", "_", "-"))
  tags   = ({ Environment = "prod", Project = var.project })
}

module "sqs" {
  source = "../../modules/sqs-queue"
  name   = lower(replace("${local.name_prefix}-queue", "_", "-"))
  tags   = ({ Environment = "prod", Project = var.project })
}

module "iam_role" {
  source = "../../modules/iam-basic-role"
  name   = lower(replace("${local.name_prefix}-role", "_", "-"))
  inline_policy_json = jsonencode({
    Version = "2012-10-17",
    Statement = [{ Effect = "Allow", Action = ["s3:ListBucket"], Resource = [module.bucket.bucket_arn] }]
  })
  tags = ({ Environment = "prod", Project = var.project })
}
