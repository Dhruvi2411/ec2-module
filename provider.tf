provider "aws" {
  region = var.aws_region
}

# Terraform knows how to talk to AWS, but you still need resources (aws_instance, aws_s3_bucket, etc.) for it to actually deploy something.

terraform {
    required_version = ">= 1.5.0"

    required_providers {
      aws = {
        source = "hashicorp/aws"
        version = "~> 5.0"
      }
    }
}