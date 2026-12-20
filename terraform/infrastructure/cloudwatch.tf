

resource "aws_cloudwatch_log_group" "codebuild" {
  name              = "/aws/codebuild/${var.project_name}"
  retention_in_days = 7
}


resource "aws_cloudwatch_log_group" "eks" {
  name = "/aws/eks/${var.project_name}-cluster/cluster"

  retention_in_days = 7

}