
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

output "github_actions_role_arn" {
  description = "IAM role assumed by GitHub Actions"
  value       = aws_iam_role.github_actions.arn
}

output "github_oidc_provider_arn" {
  description = "GitHub OIDC identity provider ARN"
  value       = aws_iam_openid_connect_provider.github.arn
}



variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "availability_zones" {
  description = "Availability zones"
  type        = list(string)
  default     = ["ap-south-1a", "ap-south-1b"]
}

variable "public_subnet_cidrs" {
  description = "public subnet cidr blocks"
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnet_cidrs" {
  description = "Private subnet cidr blocks"
  type        = list(string)
  default     = ["10.0.11.0/24", "10.0.12.0/24"]
}


output "vpc_id" {
  description = "vpc id"
  value       = aws_vpc.main.id
}

output "public_subnet_ids" {
  description = "public subnet ids"
  value       = aws_subnet.public[*].id
}

output "private_subnet_ids" {
  description = "private subnet id"
  value       = aws_subnet.private[*].id
}

output "internet_gateway_id" {
  value = aws_internet_gateway.main.id
}

output "public_route_table_id" {
  value = aws_route_table.public.id
}

output "private_route_table_id" {
  value = aws_route_table.private.id
}


output "eks_cluster_name" {
  description = "EKS cluster name"
  value       = aws_eks_cluster.main.name
}

output "eks_cluster_endpoint" {
  description = "EKS API endpoint"
  value       = aws_eks_cluster.main.endpoint
}

output "eks_cluster_arn" {
  description = "EKS cluster ARN"
  value       = aws_eks_cluster.main.arn
}

output "eks_cluster_security_group_id" {
  description = "EKS cluster security group"
  value       = aws_eks_cluster.main.vpc_config[0].cluster_security_group_id
}

output "eks_node_group_name" {
  description = "Managed node group name"
  value       = aws_eks_node_group.m7.node_group_name
}

output "eks_node_role_arn" {
  description = "Worker node IAM role ARN"
  value       = aws_iam_role.eks_node.arn
}

output "ebs_csi_role_arn" {
  description = "EBS CSI IAM role ARN"
  value       = aws_iam_role.ebs_csi.arn
}

output "eks_update_kubeconfig_command" {
  description = "Command to configure kubectl"

  value = "aws eks update-kubeconfig --region ${var.aws_region} --name ${aws_eks_cluster.main.name}"
}

output "m7_node_group_name" {
  description = "Green managed node group name"
  value       = aws_eks_node_group.m7.node_group_name
}

output "m7_node_group_arn" {
  description = "Green managed node group ARN"
  value       = aws_eks_node_group.m7.arn
}
