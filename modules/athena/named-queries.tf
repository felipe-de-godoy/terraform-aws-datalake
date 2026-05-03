# ---------------------------------------------------------------------------
# Named Athena Queries (dynamic via for_each)
# ---------------------------------------------------------------------------
resource "aws_athena_named_query" "this" {
  for_each = var.named_queries

  name      = each.key
  database  = aws_glue_catalog_database.this.name
  query     = each.value
  workgroup = aws_athena_workgroup.this.id
}
