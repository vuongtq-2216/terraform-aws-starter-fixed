variable "name" {
  type = string
}

variable "hash_key" {
  type    = string
  default = "id"
}

variable "range_key" {
  type    = string
  default = null
}

variable "attributes" {
  type = list(object({
    name = string
    type = string
  }))
  default = [
    { name = "id", type = "S" }
  ]
}

variable "tags" {
  type    = map(string)
  default = {}
}
