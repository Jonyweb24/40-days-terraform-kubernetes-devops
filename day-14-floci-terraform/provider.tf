terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"

  # Local test credentials only
  access_key = "test"
  secret_key = "test"

  # Skip real aws credential checks
  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = true

  # S3 Local endpoint compatability
  s3_use_path_style = true

  endpoints {
    s3 = "http://localhost:4566"
    dynamodb = "http://localhost:4566"
  }
}

