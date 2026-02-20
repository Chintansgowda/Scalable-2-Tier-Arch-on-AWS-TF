terraform {
  backend "s3" {
    bucket         = "tfstate-chintan-06-bucket"
    key            = "backend/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-lock"
    encrypt        = true
  }
}