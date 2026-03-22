terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region  = "ap-south-1"
  profile = "hero-dev" # This matches the name you chose in 'aws configure sso'
}

/*resource "aws_vpc" "hero_vpc" {
  cidr_block = "10.0.0.0/16"
  tags = {
    Name = "HeroVPC"
  }
}*/
module "ec2_iam_role" {
  source          = "https://github.com/krisp09/terraform-modules/tree/dev/iam"
  role_name       = "my-app-ec2-role"
  trusted_service = "ec2.amazonaws.com"
}