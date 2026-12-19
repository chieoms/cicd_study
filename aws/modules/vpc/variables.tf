#VPC
variable "vpc_name" {
  type    = string
  default = "VPC"
}

variable "vpc_cidr_block" {
  type    = string
  default = "10.0.0.0/16"
}



#PRIVATE SUBNET
variable "a_private_subnet_name" {
  type = string
  default = "a_private_subnet"
}

variable "a_private_subnet_cidr_block" {
  type = string
  default = "10.0.5.0/24"
}

variable "a_private_subnet_az" {
  type = string
  default = "us-east-1a"
}


#PUBLIC SUBNET
variable "b_private_subnet_name" {
  type = string
  default = "b_private_subnet"
}

variable "b_private_subnet_cidr_block" {
  type = string
  default = "10.0.6.0/24"
}

variable "b_private_subnet_az" {
  type = string
  default = "us-east-1b"
}


#PUBLIC SUBNET
variable "public_subnet_name" {
  type = string
  default = "public_subnet"
}

variable "public_subnet_cidr_block" {
  type = string
  default = "10.0.2.0/24"
}

variable "public_subnet_az" {
  type = string
  default = "us-east-1a"
}





# GLOBAL TAGS
variable "tags" {
  type = map(string)

  default = {
    Project   = "CICD_Study"
    Terraform = "true"
  }
}




variable "internet_gateway_name" {
  type    = string
  default = "internet-gateway"
}

variable "public_route_table_name" {
  type    = string
  default = "public-route-table"
}

variable "private_route_table_name" {
  type    = string
  default = "private-route-table"
}

variable "nat_gateway_name" {
  type    = string
  default = "nat-gateway"
}

variable "elastic_ip_name" {
  type    = string
  default = "elastic-ip"
}