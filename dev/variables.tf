variable "aws_region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "us-east-1"
}

variable "environment" {
  description = "Environment name (used in resource naming and tags)"
  type        = string
}

# --- Re-exposed module variables for convenience ---

variable "query_results_bucket_name" {
  description = "Name of the S3 bucket for Athena query results"
  type        = string
}

variable "source_data_bucket_name" {
  description = "Optional name of the S3 bucket for source data. Set to null to skip creation."
  type        = string
  default     = null
}

variable "athena_workgroup_name" {
  description = "Name of the Athena workgroup"
  type        = string
  default     = "primary"
}

variable "glue_database_name" {
  description = "Name of the Glue catalog database"
  type        = string
}

variable "glue_database_description" {
  description = "Optional description for the Glue database"
  type        = string
  default     = "Glue database for Athena queries"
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

variable "enforce_workgroup_config" {
  description = "Enforce workgroup configuration override on queries"
  type        = bool
  default     = true
}

variable "result_encryption_option" {
  description = "Encryption option for Athena query results"
  type        = string
  default     = "SSE_S3"
}

variable "query_results_expiration_days" {
  description = "Number of days after which query results expire"
  type        = number
  default     = 30
}

variable "tags" {
  description = "Common tags to apply to all resources"
  type        = map(string)
  default = {
    ManagedBy = "terraform"
  }
}
