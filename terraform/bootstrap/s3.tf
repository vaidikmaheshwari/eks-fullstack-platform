


data "aws_caller_identity" "current" {}

resource "aws_s3_bucket" "terraform_state" {
  bucket = "eks-platform-tfstate-${data.aws_caller_identity.current.account_id}-ap-south-1"

  force_destroy = false

  tags = {
    Name        = "Terraform State"
    Project     = "EKS Fullstack Platform"
    Environment = "dev"
    ManagedBy   = "terraform"
  }

  lifecycle {
    prevent_destroy = true
  }

}


resource "aws_s3_bucket_versioning" "state" {
  bucket = aws_s3_bucket.terraform_state.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "state" {
  bucket = aws_s3_bucket.terraform_state.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket_public_access_block" "state" {
  bucket = aws_s3_bucket.terraform_state.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true

}