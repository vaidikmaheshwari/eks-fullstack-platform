resource "aws_eks_cluster" "main" {

  name = "${var.project_name}-cluster"

  role_arn = aws_iam_role.eks_cluster.arn

  version = var.cluster_version

  bootstrap_self_managed_addons = false

  access_config {

    authentication_mode = "API"

    bootstrap_cluster_creator_admin_permissions = false
  }

  vpc_config {

    subnet_ids = concat(
      aws_subnet.public[*].id,
      aws_subnet.private[*].id
    )

    endpoint_public_access  = true
    endpoint_private_access = true

    public_access_cidrs = var.cluster_public_access_cidrs
  }

  kubernetes_network_config {

    ip_family = "ipv4"

    service_ipv4_cidr = "172.20.0.0/16"
  }

  upgrade_policy {
    support_type = "STANDARD"
  }

  enabled_cluster_log_types = [
    "api",
    "audit",
    "authenticator"
  ]

  depends_on = [
    aws_iam_role_policy_attachment.eks_cluster,
    aws_route_table_association.public,
    aws_route_table_association.private
  ]

  tags = {
    Name = "${var.project_name}-cluster"
  }


}

