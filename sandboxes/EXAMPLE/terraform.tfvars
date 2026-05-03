aws_region      = "us-east-1"
department_name = "EXAMPLE"

# Optional overrides — uncomment to customize resource names:
# query_results_bucket_name = "custom-athena-results"
# source_data_bucket_name   = "custom-source-data"
# glue_database_name        = "custom_database"
# athena_workgroup_name     = "custom-workgroup"

# Example Glue table — uncomment and adjust:
# glue_tables = {
#   "events" = {
#     description = "Example events table"
#     storage_descriptor = {
#       location = "s3://your-bucket/path/"
#       serde = {
#         serialization_library = "org.apache.hadoop.hive.serde2.OpenCSVSerde"
#         parameters            = { "separatorChar" = "," }
#       }
#       columns = [
#         { name = "id",   type = "string" },
#         { name = "name", type = "string" },
#       ]
#     }
#   }
# }

# Example named queries:
# named_queries = {
#   "list_all" = "SELECT * FROM events LIMIT 10"
# }

tags = {
  ManagedBy   = "terraform"
  Environment = "sandbox"
}