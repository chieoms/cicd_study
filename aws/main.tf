module "vpc" {
  source = "./modules/vpc"
}

module "server" {
  source = "./modules/server"

  key_name        = var.key_name
  public_key_name = file(var.public_key_name)

  server_sg_id                  = [module.security_group.server_sg_id]
  subnet_id                     = module.vpc.a_private_subnet_id
  aws_iam_instance_profile_name = module.iam_instance_profile.aws_iam_instance_profile_name

  tags = var.tags
}

module "security_group" {
  source = "./modules/security_group"
  vpc_id = module.vpc.vpc_id
  tags   = var.tags 
} 

module "iam_instance_profile" {
  source = "./modules/server_iam_role"

  tags = var.tags
}

module "github_iam_role" {
  source = "./modules/github_iam_role"

  github_repo     = var.github_repo
  github_username = var.github_username
  ec2_instance_id = module.server.instance_id
  github_owner_id = var.github_owner_id
  github_repo_id  = var.github_repo_id
}

module "internal_alb" {
  source              = "./modules/internal_alb"
  subnet_ids          = [module.vpc.a_private_subnet_id, module.vpc.b_private_subnet_id]
  security_group_ids  = [module.security_group.private_alb_sg_id]
  vpc_id              = module.vpc.vpc_id
  target_instance_ids = [module.server.instance_id]
}

module "cloudfront" {
  source = "./modules/cloudfront"

  private_alb_arn      = module.internal_alb.private_alb_arn
  private_alb_dns_name = module.internal_alb.private_alb_dns_name 
}
