terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}
provider "aws" {
  region                      = "us-east-1"
  access_key                  = "test"
  secret_key                  = "test"
  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = true
  s3_use_path_style = true

  endpoints {
    s3 = "http://localhost:4566"
  }
}
resource "aws_s3_bucket" "my_bucket" {
  bucket = var.bucket_name

}

resource "aws_s3_object" "my_file" {
  bucket = aws_s3_bucket.my_bucket.id
  key    = "uploads/test.txt"
  source = "test.txt"
}

resource "aws_s3_object" "other_file" {
  bucket     = aws_s3_bucket.my_bucket.id
  key        = "uploads/other.txt"
  source     = "test.txt"
  depends_on = [aws_s3_object.my_file]
}

# this is meta arguments-COUNT
# resource "aws_s3_object" "count_files" {
#   count = 5
#   bucket = aws_s3_bucket.my_bucket.id
#   key = "count/file-${count.index}.txt"
#   content = "This is file number ${count.index}"
  
# }
# this is another meta argument-for_each
resource "aws_s3_object" "named_files" {
  for_each = toset(["raw","clean","final"])
  bucket = aws_s3_bucket.my_bucket.id
  key = "data/${each.key}.txt"
  content = "This is the ${each.key} file"
}
#local block
locals {
  project_name ="data-pipeline"
  stages=["raw","clean","final"]
}
#using the locals
resource "aws_s3_object" "stage_files" {
  for_each = toset(local.stages)
  bucket = aws_s3_bucket.my_bucket.id
  key = "${local.project_name}/${each.key}.txt"
  content = "Stage:${each.key}"
  
}

data "aws_s3_object" "existing" {
  bucket = aws_s3_bucket.my_bucket.id
  key = "data-pipeline/raw.txt"
  depends_on = [ aws_s3_object.stage_files ]
}