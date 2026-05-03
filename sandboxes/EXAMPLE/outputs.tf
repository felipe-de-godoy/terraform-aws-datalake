output "department" {
  description = "Department name"
  value       = var.department_name
}

output "glue_database_name" {
  description = "Glue database name"
  value       = module.athena.glue_database_name
}

output "athena_workgroup_name" {
  description = "Athena workgroup name"
  value       = module.athena.workgroup_name
}

output "query_results_bucket" {
  description = "S3 bucket for query results"
  value       = module.athena.query_results_bucket_id
}

output "source_data_bucket" {
  description = "S3 bucket for source data (null if not created)"
  value       = module.athena.source_data_bucket_id
}

output "glue_table_names" {
  description = "Glue tables created"
  value       = module.athena.glue_table_names
}