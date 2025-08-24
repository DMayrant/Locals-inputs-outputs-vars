output "s3_bucket_name" {
  value       = aws_s3_bucket.project_bucket.bucket
  sensitive   = true #not a good security mechanism but can still be used 
  description = "The same of the s3 bucket"
}
# you can set both output and input values as sensitive 