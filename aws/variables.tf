
variable "key_name" {
  type        = string
}

variable "public_key_name" {
  type        = string
}

variable "github_username" {
  type        = string
}

variable "github_repo" {
  type        = string
}

# GLOBAL TAG
variable "tags" {
  type = map(string)
}