aws_region                = "us-east-1"
environment               = "dev"
query_results_bucket_name = "fdegodoy-athena-results-dev"
glue_database_name        = "analytics_dev"
athena_workgroup_name     = "primary"

# Optional: create a source data bucket
# source_data_bucket_name = "fdegodoy-source-data-dev"

# Example Glue table (uncomment and adjust to your data)
# glue_tables = {
#   "web_events" = {
#     description = "Web events data"
#     table_type  = "EXTERNAL_TABLE"
#     parameters  = { "classification" = "csv" }
#     storage_descriptor = {
#       location      = "s3://fdegodoy-source-data-dev/web-events/"
#       input_format  = "org.apache.hadoop.mapred.TextInputFormat"
#       output_format = "org.apache.hadoop.hive.ql.io.HiveIgnoreKeyTextOutputFormat"
#       serde = {
#         serialization_library = "org.apache.hadoop.hive.serde2.OpenCSVSerde"
#         parameters            = { "separatorChar" = "," }
#       }
#       columns = [
#         { name = "event_id",   type = "string" },
#         { name = "user_id",    type = "string" },
#         { name = "event_type", type = "string" },
#         { name = "timestamp",  type = "string" },
#       ]
#     }
#   }
# }

# Example named queries
# named_queries = {
#   "recent_events" = "SELECT * FROM web_events ORDER BY timestamp DESC LIMIT 100"
#   "user_counts"   = "SELECT event_type, COUNT(*) as cnt FROM web_events GROUP BY event_type"
# }

tags = {
  ManagedBy   = "terraform"
  Environment = "dev"
  Project     = "athena-infra"
}
