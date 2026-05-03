output "glue_database_name" {
  description = "The Glue database name"
  value       = aws_glue_catalog_database.this.name
}

output "glue_database_arn" {
  description = "The Glue database ARN"
  value       = aws_glue_catalog_database.this.arn
}

output "athena_workgroup_id" {
  description = "The Athena workgroup ID"
  value       = aws_athena_workgroup.this.id
}

output "athena_workgroup_arn" {
  description = "The Athena workgroup ARN"
  value       = aws_athena_workgroup.this.arn
}

output "query_results_bucket_arn" {
  description = "The S3 bucket ARN for Athena query results"
  value       = aws_s3_bucket.query_results.arn
}

output "query_results_bucket_id" {
  description = "The S3 bucket name for Athena query results"
  value       = aws_s3_bucket.query_results.id
}

output "source_data_bucket_arn" {
  description = "The S3 bucket ARN for source data (if created)"
  value       = var.source_data_bucket_name != null ? aws_s3_bucket.source_data[0].arn : null
}

output "source_data_bucket_id" {
  description = "The S3 bucket name for source data (if created)"
  value       = var.source_data_bucket_name != null ? aws_s3_bucket.source_data[0].id : null
}

output "glue_table_names" {
  description = "List of Glue table names created"
  value       = keys(var.glue_tables)
}
