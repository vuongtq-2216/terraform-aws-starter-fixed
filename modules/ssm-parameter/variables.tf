variable "name" {
  type = string
}

variable "value" {
  type = string
}

variable "type" {
  type    = string
  default = "String"
}

variable "kms_key_id" {
  type    = string
  default = null
}

variable "overwrite" {
  type    = bool
  default = true
}

variable "tags" {
  type    = map(string)
  default = {}
}
