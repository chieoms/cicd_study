output "instance_id" {
  value = module.server.instance_id
}

output "instance_ip" {
  value = module.server.instance_ip
}

output "aws_role_arn" {
  value = module.github_iam_role.github_deploy_role_arn
}

output "cloudfront_domain_name" {
  value = module.cloudfront.distribution_domain_name
}