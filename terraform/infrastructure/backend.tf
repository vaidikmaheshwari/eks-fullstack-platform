
terraform {
  backend "s3" {
    bucket       = "eks-platform-tfstate-871528007965-ap-south-1"
    key          = "dev/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}