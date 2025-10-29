variable "name" {
  type = string
}

variable "assume_role_service" {
  type    = string
  default = "ec2.amazonaws.com"
}

variable "inline_policy_json" {
  type    = string
  default = null
}

variable "tags" {
  type    = map(string)
  default = {}
}
