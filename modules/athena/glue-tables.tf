# ---------------------------------------------------------------------------
# Glue Catalog Tables (dynamic via for_each)
# ---------------------------------------------------------------------------
resource "aws_glue_catalog_table" "this" {
  for_each = var.glue_tables

  name          = each.key
  database_name = aws_glue_catalog_database.this.name
  description   = each.value.description
  table_type    = each.value.table_type
  parameters    = each.value.parameters

  storage_descriptor {
    location      = each.value.storage_descriptor.location
    input_format  = each.value.storage_descriptor.input_format
    output_format = each.value.storage_descriptor.output_format

    ser_de_info {
      name                  = each.value.storage_descriptor.serde.name != null ? each.value.storage_descriptor.serde.name : each.key
      serialization_library = each.value.storage_descriptor.serde.serialization_library
      parameters            = each.value.storage_descriptor.serde.parameters
    }

    dynamic "columns" {
      for_each = each.value.storage_descriptor.columns
      content {
        name    = columns.value.name
        type    = columns.value.type
        comment = columns.value.comment
      }
    }
  }

  dynamic "partition_keys" {
    for_each = each.value.partition_keys
    content {
      name    = partition_keys.value.name
      type    = partition_keys.value.type
      comment = partition_keys.value.comment
    }
  }
}
