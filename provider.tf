terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "5.84.0"
    }
  }
  backend "s3" {
    bucket = "82s-tf-remote-state" 
    key = "vpc-test"
    region = "us-east-1"
    use_lockfile = "true"
    
    
  }
}
provider "aws" {
    #configuration options
    region = "us-east-1"

}
