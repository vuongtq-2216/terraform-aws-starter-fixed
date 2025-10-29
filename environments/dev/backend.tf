terraform {
  backend "s3" {
    bucket         = "tf-vuong-20251027-1430-tfstate"
    key            = "dev/terraform.tfstate"
    region         = "ap-northeast-1"
    dynamodb_table = "tf-vuong-20251027-1430-tf-locks"
    encrypt        = true
  }
}
