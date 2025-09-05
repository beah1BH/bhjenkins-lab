provider "aws" {
  region = "us-west-2"
}
terraform {
  backend "s3" {
    bucket         = "{jenkins-state-bhgate}"   
    key            = "terraform.tfstate"
    region         = "us-west-2"
    encrypt        = true
  }
}
resource "aws_s3_bucket" "example" {
bucket = "jenkins-test-bucket-{bryce72}"
acl    = "private"
}

