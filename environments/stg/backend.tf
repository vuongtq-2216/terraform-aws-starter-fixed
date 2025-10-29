terraform {
  backend "s3" {
    bucket         = "tfstate-<your-uniq>"
    key            = "stg/terraform.tfstate"
    region         = "ap-northeast-1"
    dynamodb_table = "tf-locks-<your-uniq>"
    encrypt        = true
  }
}
