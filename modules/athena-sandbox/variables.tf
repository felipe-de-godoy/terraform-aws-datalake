variable "department_name" {
  description = "Department name (e.g., marketing, engineering, finance). Used for namespacing all resources."
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "sandbox"
}

variable "query_results_bucket_name" {
  description = "Override the auto-generated query results bucket name"
  type        = string
  default     = null
}

variable "source_data_bucket_name" {
  description = "Override the auto-generated source data bucket name"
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
  description = "Map of named Athena queries"
  type        = map(string)
  default     = {}
}

variable "enforce_workgroup_config" {
  description = "Enforce workgroup configuration"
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
  default     = {}
}
