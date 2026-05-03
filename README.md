# AWS Athena + Glue Data Catalog — Terraform

Terraform configuration for provisioning an AWS Athena query infrastructure with Glue Data Catalog, S3 buckets, and saved named queries.

## Structure

```
.
├── run.sh                         # Entrypoint — wraps terraform via Docker
├── modules/
│   └── athena/                    # Reusable Athena module
│       ├── variables.tf           # Module inputs (tables, queries, encryption, etc.)
│       ├── main.tf                # Glue DB, Athena workgroup, S3 buckets
│       ├── glue-tables.tf         # Dynamic Glue table definitions
│       ├── named-queries.tf       # Saved Athena named queries
│       └── outputs.tf             # Module outputs
└── dev/                           # Dev environment
    ├── terraform.tf               # Provider config
    ├── variables.tf               # Environment variables
    ├── main.tf                    # Module calls
    ├── outputs.tf                 # Root outputs
    └── terraform.tfvars           # Variable values (edit this)
```

## Usage

All commands go through `./run.sh` which runs Terraform inside Docker.

```bash
# Initialize (first time)
./run.sh init

# Validate configuration
./run.sh validate

# See what will be created
./run.sh plan

# Apply changes
./run.sh apply

# Destroy everything
./run.sh destroy
```

By default commands run against the `dev/` environment. Override with `ENV`:

```bash
ENV=staging ./run.sh plan
```

## AWS Credentials

Set standard AWS environment variables before running:

```bash
export AWS_PROFILE=my-profile
# or
export AWS_ACCESS_KEY_ID=...
export AWS_SECRET_ACCESS_KEY=...
export AWS_SESSION_TOKEN=...  # if using MFA
```

The `run.sh` script passes these through to the Docker container automatically.

## Adding Environments

Copy the `dev/` directory:

```bash
cp -r dev staging
# Edit staging/terraform.tfvars for staging values
ENV=staging ./run.sh plan
```

## Glue Tables

Edit `dev/terraform.tfvars` and add table definitions to the `glue_tables` map. See the commented example in that file for the structure — supports CSV, Parquet, JSON, and other formats via SerDe configuration.

## Named Queries

Add saved queries in `dev/terraform.tfvars`:

```hcl
named_queries = {
  "recent_events" = "SELECT * FROM web_events ORDER BY timestamp DESC LIMIT 100"
}
```

## Resources Created

| Resource | Purpose |
|---|---|
| S3 Bucket | Athena query results (with encryption, lifecycle, public access block) |
| S3 Bucket (optional) | Source data bucket |
| Glue Catalog Database | Schema container for tables |
| Glue Catalog Tables | Table definitions with columns, SerDe, partitions |
| Athena Workgroup | Query execution context with result config |
| Athena Named Queries | Saved queries for reuse |
