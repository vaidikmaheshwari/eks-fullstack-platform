
variable "aws_region" {
  description = "AWS region for infrastructure"
  type        = string
  default     = "ap-south-1"
}
variable "project_name" {
  description = "Name of our devops project"
  type        = string
  default     = "eks-platform"
}
variable "environment" {
  description = "deployment environment"
  type        = string
  default     = "dev"
}
variable "ecr_repositories" {
  description = "application ecr repositories"
  type        = set(string)
  default = [
    "frontend",
    "user-service",
    "task-service"
  ]

}

variable "github_repository_url" {
  description = "GitHub source code repoistory URL"
  type        = string
}