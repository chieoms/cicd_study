
variable "security_group_name" {
  type = string
  default = "server_sg"
}

variable "tags" {
  type = map(string)
}