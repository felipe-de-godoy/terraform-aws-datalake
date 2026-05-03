output "glue_database_name" {
  description = "The Glue database name"
  value       = module.athena.glue_database_name
}

output "glue_database_arn" {
  description = "The Glue database ARN"
  value       = module.athena.glue_database_arn
}

output "athena_workgroup_id" {
  description = "The Athena workgroup ID"
  value       = module.athena.athena_workgroup_id
}

output "athena_workgroup_arn" {
  description = "The Athena workgroup ARN"
  value       = module.athena.athena_workgroup_arn
}

output "query_results_bucket_arn" {
  description = "The S3 bucket ARN for Athena query results"
  value       = module.athena.query_results_bucket_arn
}

output "query_results_bucket_id" {
  description = "The S3 bucket name for Athena query results"
  value       = module.athena.query_results_bucket_id
}

output "source_data_bucket_id" {
  description = "The S3 bucket name for source data (if created)"
  value       = module.athena.source_data_bucket_id
}

output "source_data_bucket_arn" {
  description = "The S3 bucket ARN for source data (if created)"
  value       = module.athena.source_data_bucket_arn
}

output "glue_table_names" {
  description = "List of Glue table names created"
  value       = module.athena.glue_table_names
}

output "department" {
  description = "The department name this sandbox was created for"
  value       = var.department_name
}

output "workgroup_name" {
  description = "Generated Athena workgroup name"
  value       = local.generated_workgroup
}
