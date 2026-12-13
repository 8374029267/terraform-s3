output "bucket_name" {
  value = aws_s3_bucket.my_bucket.bucket

}
output "bucket_arn" {
  value = aws_s3_bucket.my_bucket.arn

}

output "file_key" {
  value = aws_s3_object.my_file.key
}