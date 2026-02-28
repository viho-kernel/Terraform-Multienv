terraform {
    required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.3.0"
    }
  
    }

    backend "s3" {
        bucket = "backend-config-s312321321"
        key = "key:/terraform.tfstate"
        region = "us-east-1"
        encrypt = true
        use_lockfile = true
              
    }
}

  provider "aws" {
    region = "us-east-1"
}