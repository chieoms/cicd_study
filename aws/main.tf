module "server" {
  source = "./modules/server"

  key_name = var.key_name
  public_key_name = file(var.public_key_name)

  server_sg_id = [ module.security_group.security_group_id ]
  aws_iam_instance_profile_name = module.iam_instance_profile.aws_iam_instance_profile_name
  
  tags = var.tags
}

module "security_group" { 
  source = "./modules/security_group"

  tags = var.tags
}

module "iam_instance_profile" {
  source = "./modules/server_iam_role"

  tags = var.tags
}

module "github_iam_role" {
  source = "./modules/github_iam_role"

  github_repo = var.github_repo
  github_username = var.github_username
  ec2_instance_id = module.server.instance_id
}

module "github_repos_secret_export" {
  source = "./modules/github_repos_secret_export"

  aws_role_arn_value = module.github_iam_role.github_deploy_role_arn
  github_repo = var.github_repo
}