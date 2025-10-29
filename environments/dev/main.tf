locals {
  name_prefix = "${var.project}-dev"
}

module "kms" {
  source      = "../../modules/kms"
  alias       = "${local.name_prefix}-cmk"
  description = "KMS for ${local.name_prefix}"
  tags        = ({ Environment = "dev", Project = var.project })
}

module "bucket" {
  source        = "../../modules/s3-bucket"
  name          = lower(replace("${local.name_prefix}-data", "_", "-"))
  kms_key_arn   = module.kms.key_arn
  force_destroy = true
  tags          = ({ Environment = "dev", Project = var.project })
}

module "ddb" {
  source = "../../modules/dynamodb"
  name   = "${local.name_prefix}-table"
  attributes = [ { name = "id", type = "S" } ]
  tags   = ({ Environment = "dev", Project = var.project })
}

module "logs" {
  source      = "../../modules/cloudwatch-log-group"
  name        = "/${var.project}/dev/app"
  kms_key_arn = null
  tags        = ({ Environment = "dev", Project = var.project })
}

module "param_example" {
  source = "../../modules/ssm-parameter"
  name   = "/${var.project}/dev/example"
  value  = "hello-dev"
  type   = "String"
  tags   = ({ Environment = "dev", Project = var.project })
}

module "sns" {
  source = "../../modules/sns-topic"
  name   = lower(replace("${local.name_prefix}-topic", "_", "-"))
  tags   = ({ Environment = "dev", Project = var.project })
}

module "sqs" {
  source = "../../modules/sqs-queue"
  name   = lower(replace("${local.name_prefix}-queue", "_", "-"))
  tags   = ({ Environment = "dev", Project = var.project })
}

module "iam_role" {
  source = "../../modules/iam-basic-role"
  name   = lower(replace("${local.name_prefix}-role", "_", "-"))
  inline_policy_json = jsonencode({
    Version = "2012-10-17",
    Statement = [{ Effect = "Allow", Action = ["s3:ListBucket"], Resource = [module.bucket.bucket_arn] }]
  })
  tags = ({ Environment = "dev", Project = var.project })
}
