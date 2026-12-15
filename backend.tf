terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    tls = {
      source  = "hashicorp/tls"
      version = "~> 4.0"
    }
    local = { 
      source  = "hashicorp/local"
      version = "~> 2.0"
    }
  }

  backend "s3" {
    bucket         = "mahesh-devops-terraform-state1"   # your bucket name from Step 4
    key            = "cicd-project/terraform.tfstate" #is the key (path) where Terraform stores its state file inside your S3 bucket.
    region         = "us-east-1"              # change if you used a different region
    dynamodb_table = "terraform-locks"
    encrypt        = true
  }
}

provider "aws" {
  region = "us-east-1"
}
