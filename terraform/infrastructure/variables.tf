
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

variable "cluster_version" {
  description = "Kubernetes version for EKS"
  type        = string
  default     = "1.35"
}

variable "node_instance_types" {
  description = "EC2 instance types for worker nodes"
  type        = list(string)
  default     = ["t3.small"]
}

variable "node_desired_size" {
  description = "Desired number of worker nodes"
  type        = number
  default     = 2
}

variable "node_min_size" {
  description = "Minimum number of worker nodes"
  type        = number
  default     = 2
}

variable "node_max_size" {
  description = "Maximum number of worker nodes"
  type        = number
  default     = 4
}

variable "node_disk_size" {
  description = "Worker node root volume size in GiB"
  type        = number
  default     = 20
}

variable "cluster_admin_arn" {
  description = "IAM principal allowed to administer EKS"
  type        = string
}

variable "cluster_public_access_cidrs" {
  description = "Allowed public CIDRs for EKS API access"
  type        = list(string)
}

variable "m7_node_instance_types" {
  description = "Instance types for green node group"
  type        = list(string)
  default     = ["m7i-flex.large"]
}

variable "m7_node_desired_size" {
  type    = number
  default = 2
}

variable "m7_node_min_size" {
  type    = number
  default = 2
}

variable "m7_node_max_size" {
  type    = number
  default = 4
}


