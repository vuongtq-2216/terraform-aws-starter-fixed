variable "alias" {
  type = string
}

variable "description" {
  type    = string
  default = "Project KMS key"
}

variable "tags" {
  type    = map(string)
  default = {}
}
