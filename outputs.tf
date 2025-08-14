output "bucket_name" {
  description = "Nombre del bucket creado"
  value       = aws_s3_bucket.this.bucket
}

output "bucket_arn" {
  description = "ARN del bucket creado"
  value       = aws_s3_bucket.this.arn
}

output "bucket_regional_domain_name" {
  description = "Nombre de dominio regional del bucket"
  value       = aws_s3_bucket.this.bucket_regional_domain_name
}

output "bucket_domain_name" {
  description = "Nombre de dominio del bucket"
  value       = aws_s3_bucket.this.bucket_domain_name
}
