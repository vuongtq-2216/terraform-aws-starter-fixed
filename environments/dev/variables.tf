variable "aws_region" {
  type = string
  default = "ap-northeast-1"
}
variable "project" {
  type    = string
  default = "terraform-aws-starter"
}
variable "common_tags" {
  type = map(string)
  default = { ManagedBy = "Terraform" }
}
variable "aws_profile" {
  type    = string
  default = "terraform-user-dev"
}
