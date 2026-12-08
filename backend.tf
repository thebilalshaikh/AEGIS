terraform {
  backend "s3" {
    bucket       = "aegis-tfstate-ap-south-1-291761344179"
    key          = "aegis/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}