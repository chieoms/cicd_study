variable "ami" {
  type    = string
  default = "ami-0bea84de378110048"
}

variable "instance_type" {
  type    = string
  default = "t2.medium"
}

variable "availability_zone" {
  type    = string
  default = "us-east-1c"
}


variable "security_group_tags" {
  type = map(string)
  default = {
    Name      = "server_sg"
    Project   = "cicd_study"
    Terraform = "true"
  }
}


variable "server_name" {
  type    = string
  default = "server"
}

# GLOBAL TAG
variable "tags" {
  type = map(string)
  default = {
    Project   = "cicd_study"
    Terraform = true
  }
}