

resource "aws_ecr_repository" "application" {
  for_each = var.ecr_repositories
  name     = "${var.project_name}/${each.key}"

  image_tag_mutability = "IMMUTABLE"

  force_delete = false
  image_scanning_configuration {
    scan_on_push = true
  }

  encryption_configuration {
    encryption_type = "AES256"
  }

  tags = {
    Name = each.key
  }
}