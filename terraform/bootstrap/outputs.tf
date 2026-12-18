output "state_bucket_name" {
  description = "Terraform remote state bucket"
  value       = aws_s3_bucket.terraform_state.id
}

output "aws_region" {
  value = "ap-south-1"
}