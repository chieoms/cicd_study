variable "server_name" {
  type    = string
  default = "server"
}

variable "subnet_id" {
  type    = string
}

variable "ami" {
  type    = string
  default = "ami-0bea84de378110048"
}

variable "instance_type" {
  type    = string
  default = "t2.medium"
}

variable "volume_size" {
  type = number
  default = 15
}

variable "server_sg_id" {
  type = list(string)
}

variable "key_name" {
  type = string
}

variable "public_key_name" {
  type = string
}

variable "aws_iam_instance_profile_name" {
  type = string
}

variable "user_data" {
  type = string
  default = null
}

# GLOBAL TAG
variable "tags" {
  type = map(string)
}
