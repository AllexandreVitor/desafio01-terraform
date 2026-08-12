provider "aws" {
    access_key                  =   "test"
    secret_key                  =   "test"
    region                      =   "us-east-1"
    s3_use_path_style           =   true
    skip_credentials_validation =   true
    skip_metadata_api_check     =   true
    skip_requesting_account_id  =   true

    endpoints {
        s3 = "http://s3.localhost.localstack.cloud:4566"
    }
}

resource "aws_s3_bucket" "frontend" {
    bucket = "desafio-01"
}

resource "aws_s3_bucket_website_configuration" "frontend_website" {
    bucket = aws_s3_bucket.frontend.id

    index_document {
        suffix = "index.html"
    }
}