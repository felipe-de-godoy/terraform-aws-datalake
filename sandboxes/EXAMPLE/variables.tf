variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "department_name" {
  description = "Department name (e.g., marketing, engineering). Used to namespace all resources."
  type        = string
}

variable "query_results_bucket_name" {
  description = "Override the auto-generated S3 bucket name for query results"
  type        = string
  default     = null
}

variable "source_data_bucket_name" {
  description = "Override the auto-generated S3 bucket name for source data"
  type        = string
  default     = null
}

variable "glue_database_name" {
  description = "Override the auto-generated Glue database name"
  type        = string
  default     = null
}

variable "athena_workgroup_name" {
  description = "Override the auto-generated Athena workgroup name"
  type        = string
  default     = null
}

variable "glue_tables" {
  description = "Map of Glue table definitions"
  type = map(object({
    description = optional(string, "")
    table_type  = optional(string, "EXTERNAL_TABLE")
    parameters  = optional(map(string), {})
    storage_descriptor = object({
      location      = string
      input_format  = optional(string, "org.apache.hadoop.mapred.TextInputFormat")
      output_format = optional(string, "org.apache.hadoop.hive.ql.io.HiveIgnoreKeyTextOutputFormat")
      serde = object({
        name                  = optional(string)
        serialization_library = string
        parameters            = optional(map(string), {})
      })
      columns = list(object({
        name    = string
        type    = string
        comment = optional(string, "")
      }))
    })
    partition_keys = optional(list(object({
      name    = string
      type    = string
      comment = optional(string, "")
    })), [])
  }))
  default = {}
}

variable "named_queries" {
  description = "Map of named Athena queries (name → SQL)"
  type        = map(string)
  default     = {}
}

variable "tags" {
  description = "Common tags applied to all resources"
  type        = map(string)
  default = {
    ManagedBy = "terraform"
  }
}