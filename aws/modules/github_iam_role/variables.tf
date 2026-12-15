variable "aws_region" {
  default = "us-east-1"
}

variable "github_username" {
  type        = string
}

variable "github_repo" {
  type        = string
}

variable "ec2_instance_id" {
  type        = string
}

variable "github_owner_id" {
  description = "Numeric GitHub user/org ID for the repository owner"
  type        = string
}

variable "github_repo_id" {
  description = "Numeric GitHub repository ID"
  type        = string
}