output "bucket_name" {
  value = aws_s3_bucket.my_bucket.bucket

}
output "bucket_arn" {
  value = aws_s3_bucket.my_bucket.arn

}

output "file_key" {
  value = aws_s3_object.my_file.key
}

# output "count_files" {
#   value = aws_s3_object.count_files[*].key
  
# }
output "bucket_arn_from_data" {
  value = data.aws_s3_object.existing.arn
  
}