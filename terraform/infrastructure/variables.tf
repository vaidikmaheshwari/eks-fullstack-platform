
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

variable "github_owner" {
  description = "GitHub repository owner"
  type        = string
  default     = "vaidikmaheshwari"
}

variable "github_repository" {
  description = "GitHub repository name"
  type        = string
  default     = "eks-fullstack-platform"
}

variable "github_branch" {
  description = "Branch allowed to assume AWS IAM role"
  type        = string
  default     = "main"
}

variable "github_owner_id" {
  description = "Immutable GitHub repository owner ID"
  type        = string
  default     = "76858684"
}

variable "github_repository_id" {
  description = "Immutable GitHub repository ID"
  type        = string
  default     = "1501539490"
}