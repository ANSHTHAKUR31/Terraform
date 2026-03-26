terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.37.0"
    }
  }
  backend "s3" {
     bucket = "ansh-terraform-prod-bucket"
     key="terraform.tfstate"
     region = "us-east-2"
     dynamodb_table = "ansh-terraform-prod-table"
  }
}
