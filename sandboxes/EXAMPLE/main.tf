module "athena" {
  source = "../../modules/athena-sandbox"

  department_name           = var.department_name
  environment               = "sandbox"
  query_results_bucket_name = var.query_results_bucket_name
  source_data_bucket_name   = var.source_data_bucket_name
  glue_database_name        = var.glue_database_name
  athena_workgroup_name     = var.athena_workgroup_name
  glue_tables               = var.glue_tables
  named_queries             = var.named_queries
  tags                      = var.tags
}