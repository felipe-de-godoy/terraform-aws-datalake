module "athena" {
  source = "../modules/athena"

  environment                   = var.environment
  query_results_bucket_name     = var.query_results_bucket_name
  source_data_bucket_name       = var.source_data_bucket_name
  athena_workgroup_name         = var.athena_workgroup_name
  glue_database_name            = var.glue_database_name
  glue_database_description     = var.glue_database_description
  glue_tables                   = var.glue_tables
  named_queries                 = var.named_queries
  enforce_workgroup_config      = var.enforce_workgroup_config
  result_encryption_option      = var.result_encryption_option
  query_results_expiration_days = var.query_results_expiration_days
  tags                          = var.tags
}
