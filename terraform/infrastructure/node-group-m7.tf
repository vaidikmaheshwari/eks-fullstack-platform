resource "aws_eks_node_group" "m7" {

  cluster_name    = aws_eks_cluster.main.name
  node_group_name = "${var.project_name}-m7-node-group"

  node_role_arn = aws_iam_role.eks_node.arn

  subnet_ids = aws_subnet.public[*].id

  version = var.cluster_version

  instance_types = var.m7_node_instance_types

  ami_type = "AL2023_x86_64_STANDARD"

  capacity_type = "ON_DEMAND"

  disk_size = var.node_disk_size

  scaling_config {
    desired_size = var.m7_node_desired_size
    min_size     = var.m7_node_min_size
    max_size     = var.m7_node_max_size
  }

  update_config {
    max_unavailable = 1
  }

  labels = {
    environment = var.environment
    workload    = "general"
    nodepool    = "m7"
  }

  depends_on = [
    aws_iam_role_policy_attachment.eks_node,
    aws_eks_addon.vpc_cni
  ]

  lifecycle {
    ignore_changes = [
      scaling_config[0].desired_size
    ]
  }
  tags = {
    Name = "${var.project_name}-m7-node-group"
  }
}