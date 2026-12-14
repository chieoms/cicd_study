resource "github_actions_variable" "aws_role_arn" {
  repository    = var.github_repo
  variable_name = "AWS_ROLE_ARN"
  value         = var.aws_role_arn_value
}