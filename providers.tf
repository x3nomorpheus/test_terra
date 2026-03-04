terraform {
  required_version = ">= 1.3.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket  = "interview-terraform-state"
    key     = "terraform/ec2-demo.tfstate"
    region  = "eu-west-1"
    encrypt = true
  }
}

provider "aws" {
  region     = var.aws_region
}

data "aws_ami" "amazon-linux" {
  most_recent = true
  
  filter {
    name   = "owner-alias"
    values = ["amazon"]
  }

}


