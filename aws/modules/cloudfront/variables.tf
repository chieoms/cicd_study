variable "distribution_name" {
  type        = string
  default = "my-distribution"
}

variable "private_alb_arn" {
  type        = string
  description = "ARN of the private ALB (used to create VPC Origin)"
}

variable "private_alb_dns_name" {
  type        = string
  description = "DNS name of the private ALB, used as CloudFront origin domain_name"
}

variable "origin_http_port" {
  type    = number
  default = 80
}

variable "origin_https_port" {
  type    = number
  default = 443
}

variable "origin_protocol_policy" {
  type        = string
  default     = "http-only"
  description = "Protocol CloudFront uses to reach the ALB: http-only / https-only / match-viewer"
  validation {
    condition     = contains(["http-only", "https-only", "match-viewer"], var.origin_protocol_policy)
    error_message = "Must be http-only, https-only, or match-viewer."
  }
}

variable "origin_read_timeout" {
  type    = number
  default = 60
}

variable "origin_keepalive_timeout" {
  type    = number
  default = 5
}

variable "viewer_protocol_policy" {
  type    = string
  default = "redirect-to-https"
}

variable "allowed_methods" {
  type    = list(string)
  default = ["GET", "HEAD", "OPTIONS"]
}

variable "cache_policy_id" {
  type        = string
  default     = "658327ea-f89d-4fab-a63d-7e88639e58f6" # Managed-CachingOptimized
  description = "CloudFront cache policy ID"
}

variable "origin_request_policy_id" {
  type        = string
  default     = null
  description = "Origin request policy ID, leave empty for static content"
}

variable "default_root_object" {
  type    = string
  default = "index.html"
}

variable "aliases" {
  type    = list(string)
  default = []
}

variable "acm_certificate_arn" {
  type        = string
  default     = null
  description = "Custom domain certificate ARN (us-east-1), uses CloudFront default certificate when null"
}

variable "price_class" {
  type    = string
  default = "PriceClass_100"
}

variable "is_ipv6_enabled" {
  type    = bool
  default = true
}

variable "comment" {
  type    = string
  default = "Static site via private ALB VPC origin"
}

variable "geo_restriction_type" {
  type    = string
  default = "none"
}

variable "geo_restriction_locations" {
  type    = list(string)
  default = []
}

variable "tags" {
  type    = map(string)
  default = {}
}