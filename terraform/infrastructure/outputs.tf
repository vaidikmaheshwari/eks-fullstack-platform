
output "ecr_repository_urls" {
  description = "URLs of application ecr repositories"

  value = {
    for name, repo in aws_ecr_repository.application :
    name => repo.repository_url
  }
}

output "aws_region" {
  value = var.aws_region

}

output "environment" {
  value = var.environment

}

output "codebuild_project_name" {
  description = "AWS codebuild project name"
  value       = aws_codebuild_project.application.name
}
output "codebuild_role_arn" {
  description = "IAM role used by codebuild"
  value       = aws_iam_role.codebuild.arn
}
output "codebuild_log_group" {
  value = aws_cloudwatch_log_group.codebuild.name
}