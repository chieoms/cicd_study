variable "private_alb_name" {
  type        = string
  default = "private-alb"
}

variable "vpc_id" {
  type        = string
  description = "VPC ID where the ALB will be created"
}

variable "subnet_ids" {
  type        = list(string)
  description = "List of private subnet IDs (at least 2, in different AZs)"
}

variable "security_group_ids" {
  type = list(string)
}

variable "target_port" {
  type    = number
  default = 80
}

variable "target_protocol" {
  type    = string
  default = "HTTP"
}

variable "target_type" {
  type    = string
  default = "instance"
  validation {
    condition     = contains(["instance", "ip", "lambda"], var.target_type)
    error_message = "target_type must be instance, ip, or lambda."
  }
}

variable "target_instance_ids" {
  type        = list(string)
  default     = []
  description = "EC2 instance IDs to register with the target group"
}

variable "listener_port" {
  type    = number
  default = 80
}

variable "health_check_path" {
  type    = string
  default = "/"
}

variable "health_check_port" {
  type    = string
  default = "traffic-port"
}

variable "health_check_timeout" {
  type    = number
  default = 5
}

variable "health_check_interval" {
  type    = number
  default = 30
}

variable "healthy_threshold" {
  type    = number
  default = 2
}

variable "unhealthy_threshold" {
  type    = number
  default = 2
}

variable "health_check_matcher" {
  type    = string
  default = "200"
}

variable "enable_deletion_protection" {
  type    = bool
  default = false
}

variable "idle_timeout" {
  type    = number
  default = 60
}

variable "enable_http2" {
  type    = bool
  default = true
}

# GLOBAL TAG
variable "tags" {
  type = map(string)
  default = {
    Terraform = true
  }
}