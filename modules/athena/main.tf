data "aws_caller_identity" "current" {}

data "aws_region" "current" {}

locals {
  common_name = "${var.environment}-athena"
}

# ---------------------------------------------------------------------------
# S3 bucket for Athena query results
# ---------------------------------------------------------------------------
resource "aws_s3_bucket" "query_results" {
  bucket        = var.query_results_bucket_name
  force_destroy = true

  tags = merge(var.tags, {
    Name        = var.query_results_bucket_name
    Environment = var.environment
  })
}

resource "aws_s3_bucket_server_side_encryption_configuration" "query_results" {
  bucket = aws_s3_bucket.query_results.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = var.result_encryption_option == "SSE_KMS" ? "aws:kms" : "AES256"
    }
  }
}

resource "aws_s3_bucket_lifecycle_configuration" "query_results" {
  bucket = aws_s3_bucket.query_results.id

  rule {
    id     = "expire-old-results"
    status = "Enabled"

    filter {
      prefix = ""
    }

    expiration {
      days = var.query_results_expiration_days
    }

    abort_incomplete_multipart_upload {
      days_after_initiation = 7
    }
  }
}

resource "aws_s3_bucket_public_access_block" "query_results" {
  bucket = aws_s3_bucket.query_results.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# ---------------------------------------------------------------------------
# Optional S3 bucket for source data
# ---------------------------------------------------------------------------
resource "aws_s3_bucket" "source_data" {
  count = var.source_data_bucket_name != null ? 1 : 0

  bucket        = var.source_data_bucket_name
  force_destroy = true

  tags = merge(var.tags, {
    Name        = var.source_data_bucket_name
    Environment = var.environment
  })
}

resource "aws_s3_bucket_public_access_block" "source_data" {
  count = var.source_data_bucket_name != null ? 1 : 0

  bucket = aws_s3_bucket.source_data[0].id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# ---------------------------------------------------------------------------
# Glue Catalog Database
# ---------------------------------------------------------------------------
resource "aws_glue_catalog_database" "this" {
  name        = var.glue_database_name
  description = var.glue_database_description

  tags = merge(var.tags, {
    Environment = var.environment
  })
}

# ---------------------------------------------------------------------------
# Athena Workgroup
# ---------------------------------------------------------------------------
resource "aws_athena_workgroup" "this" {
  name        = var.athena_workgroup_name
  description = "Athena workgroup for ${var.environment} environment"

  configuration {
    enforce_workgroup_configuration = var.enforce_workgroup_config

    result_configuration {
      output_location = "s3://${aws_s3_bucket.query_results.id}/output/"

      encryption_configuration {
        encryption_option = var.result_encryption_option
      }
    }
  }

  tags = merge(var.tags, {
    Environment = var.environment
  })
}
