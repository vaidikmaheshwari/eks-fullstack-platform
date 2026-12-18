



resource "aws_codebuild_project" "application" {

  name        = "${var.project_name}-build"
  description = "build and push application docker images"

  service_role   = aws_iam_role.codebuild.arn
  build_timeout  = 30
  queued_timeout = 30

  artifacts {
    type = "NO_ARTIFACTS"
  }

  environment {
    compute_type = "BUILD_GENERAL1_SMALL"
    image        = "aws/codebuild/standard:7.0"
    type         = "LINUX_CONTAINER"

    privileged_mode = true

    environment_variable {
      name  = "AWS_REGION"
      value = var.aws_region
    }

    environment_variable {
      name  = "PROJECT_NAME"
      value = var.project_name
    }

    environment_variable {
      name  = "AWS_ACCOUNT_ID"
      value = data.aws_caller_identity.current.account_id
    }
  }

  source {
    type      = "GITHUB"
    location  = var.github_repository_url
    buildspec = "buildspec.yml"
  }

  source_version = "refs/heads/main"

  logs_config {
    cloudwatch_logs {
      status      = "ENABLED"
      group_name  = aws_cloudwatch_log_group.codebuild.name
      stream_name = "application-build"
    }
  }
  depends_on = [
    aws_iam_role_policy.codebuild
  ]

}

data "aws_caller_identity" "current" {}