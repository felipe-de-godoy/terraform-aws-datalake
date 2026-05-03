# Setting Up AWS Athena with Terraform — A Beginner's Guide

If you've ever needed to run SQL queries directly against data sitting in S3, you've probably come across **AWS Athena**. It's serverless, you pay only for the data scanned, and there's no cluster to manage. The tricky part is setting everything up correctly: the Glue catalog, the workgroup, the S3 buckets, and making sure permissions work. This post walks through doing it right with Terraform.

## What We're Building

We'll provision:

- A **Glue Catalog database** — the container for your table definitions
- **Glue Catalog tables** — schema definitions telling Athena how to read your data (CSV, Parquet, JSON, etc.)
- An **Athena workgroup** — where queries run, with result location and encryption configured
- An **S3 bucket** for query results (with encryption, lifecycle policies, and public access blocked)
- Optionally, an **S3 bucket** for source data

All of this wrapped in a reusable Terraform module so you can deploy it to dev, staging, and prod with minimal repetition.

## Why Terraform?

You *could* click through the AWS Console. But:

- **Repeatability**: `terraform apply` gives you the same result every time
- **Version control**: your infrastructure is code, tracked in git
- **Diff before apply**: `terraform plan` shows exactly what will change
- **Teardown**: `terraform destroy` removes everything cleanly

## The Structure

```
├── run.sh                    # Runs terraform inside Docker (no local install needed)
├── modules/athena/           # Reusable module
└── dev/                      # Dev environment (add staging/, prod/ later)
```

The module exposes everything as variables — table definitions, bucket names, encryption settings — so the module itself never changes between environments. Only the `.tfvars` files differ.

## Key Terraform Resources

### Glue Database

```hcl
resource "aws_glue_catalog_database" "this" {
  name        = var.glue_database_name
  description = var.glue_database_description
}
```

Simple — just a name and description. This is where your tables live.

### Glue Tables (Dynamic)

Instead of hardcoding tables, we use a `for_each` loop over a map variable. Each table specifies its schema, SerDe (the library that reads your data format), and S3 location:

```hcl
resource "aws_glue_catalog_table" "this" {
  for_each = var.glue_tables

  name          = each.key
  database_name = aws_glue_catalog_database.this.name
  table_type    = each.value.table_type

  storage_descriptor {
    location      = each.value.storage_descriptor.location
    input_format  = each.value.storage_descriptor.input_format
    output_format = each.value.storage_descriptor.output_format

    ser_de_info {
      serialization_library = each.value.storage_descriptor.serde.serialization_library
      parameters            = each.value.storage_descriptor.serde.parameters
    }

    dynamic "columns" {
      for_each = each.value.storage_descriptor.columns
      content {
        name = columns.value.name
        type = columns.value.type
      }
    }
  }
}
```

The `dynamic` blocks handle variable-length column definitions. For CSV data, the SerDe is `OpenCSVSerde`; for Parquet, it's `ParquetHiveSerDe`.

### Athena Workgroup

```hcl
resource "aws_athena_workgroup" "this" {
  name = var.athena_workgroup_name

  configuration {
    enforce_workgroup_configuration = true

    result_configuration {
      output_location = "s3://${bucket}/output/"

      encryption_configuration {
        encryption_option = "SSE_S3"
      }
    }
  }
}
```

The workgroup controls where results go and how they're encrypted. `enforce_workgroup_configuration = true` means users can't override these settings in their queries.

## Defining Tables in tfvars

This is where you define your actual data schema:

```hcl
glue_tables = {
  "web_events" = {
    description = "Web events data"
    table_type  = "EXTERNAL_TABLE"
    parameters  = { "classification" = "csv" }
    storage_descriptor = {
      location      = "s3://my-bucket/web-events/"
      serde = {
        serialization_library = "org.apache.hadoop.hive.serde2.OpenCSVSerde"
        parameters            = { "separatorChar" = "," }
      }
      columns = [
        { name = "event_id",   type = "string" },
        { name = "user_id",    type = "string" },
        { name = "event_type", type = "string" },
        { name = "timestamp",  type = "string" },
      ]
    }
  }
}
```

## Running It

```bash
# First time setup
./run.sh init

# Validate everything
./run.sh validate

# Preview changes
./run.sh plan

# Apply (requires AWS credentials)
./run.sh apply

# Query in the AWS Console
# Go to Athena → select your database → run SELECT * FROM web_events LIMIT 10
```

## What About Costs?

Athena charges **$5 per TB of data scanned**. With a well-defined schema and partitioned tables, you can keep costs low. The S3 bucket for results costs pennies for small workloads. The Glue Catalog itself is free.

## Next Steps

- **Partition your tables** — add `partition_keys` to your table definitions for better query performance and lower costs
- **Add a Glue Crawler** — if your schema changes frequently, a crawler can auto-discover it
- **S3 backend** — for team use, configure an S3 backend to share Terraform state
- **CI/CD** — wire `./run.sh plan` and `./run.sh apply` into GitHub Actions

The full code is on [GitHub](https://github.com/fdegodoy/terraform-athena) — fork it and adapt it to your data.
