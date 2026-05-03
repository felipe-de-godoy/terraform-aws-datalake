locals {
  # Auto-generate resource names from department + environment
  generated_results_bucket = coalesce(
    var.query_results_bucket_name,
    "sandbox-${var.department_name}-athena-results"
  )
  generated_source_bucket = coalesce(
    var.source_data_bucket_name,
    "sandbox-${var.department_name}-data"
  )
  generated_database = coalesce(
    var.glue_database_name,
    replace("${var.department_name}_${var.environment}", "-", "_")
  )
  generated_workgroup = coalesce(
    var.athena_workgroup_name,
    "sandbox-${var.department_name}"
  )
}

module "athena" {
  source = "../athena"

  environment                   = var.environment
  query_results_bucket_name     = local.generated_results_bucket
  source_data_bucket_name       = local.generated_source_bucket
  athena_workgroup_name         = local.generated_workgroup
  glue_database_name            = local.generated_database
  glue_database_description     = "Sandbox database for ${var.department_name}"
  glue_tables                   = var.glue_tables
  named_queries                 = var.named_queries
  enforce_workgroup_config      = var.enforce_workgroup_config
  result_encryption_option      = var.result_encryption_option
  query_results_expiration_days = var.query_results_expiration_days
  tags = merge(var.tags, {
    Department = var.department_name
  })
}
