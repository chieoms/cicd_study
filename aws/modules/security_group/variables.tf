
variable "security_group_name" {
  type = string
  default = "server_sg"
}


variable "private_alb_security_group_name" {
  type = string
  default = "private_alb_sg"
}

variable "vpc_id" {
  type = string
}

variable "tags" {
  type = map(string)
}