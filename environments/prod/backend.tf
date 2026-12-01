
terraform {
  backend "s3" {
    bucket       = "sre-tfstate-821224640947-ap-south-1"
    key          = "blueprint/prod/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}
