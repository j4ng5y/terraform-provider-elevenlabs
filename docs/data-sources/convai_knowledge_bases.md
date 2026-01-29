# elevenlabs_convai_knowledge_bases

Lists Conversational AI knowledge base documents in your ElevenLabs workspace. Supports search, type filters, and pagination.

## Example Usage

```hcl
data "elevenlabs_convai_knowledge_bases" "docs" {
  search                   = "Product"
  show_only_owned_documents = true
  types                    = ["url", "file"]
  page_size                = 50
}

output "document_ids" {
  value = [for d in data.elevenlabs_convai_knowledge_bases.docs.documents : d.documentation_id]
}

output "has_more" {
  value = data.elevenlabs_convai_knowledge_bases.docs.has_more
}
```

## Argument Reference

- **search** (Optional) — Full-text search to filter documents by name.
- **show_only_owned_documents** (Optional) — Limit results to documents owned by the authenticated workspace.
- **types** (Optional) — List of document types to include (e.g. `url`, `file`, `text`, `folder`).
- **page_size** (Optional) — Number of records per page (max 100).
- **cursor** (Optional) — Pagination cursor from a previous response (use when `has_more` is true).

## Attribute Reference

- **documents** — List of knowledge base documents. Each object has:
  - **documentation_id** — Document identifier.
  - **name** — Document name.
  - **type** — Document type (url, file, text, folder).
  - **status** — Processing or sync status.
  - **metadata_json** — JSON-encoded metadata.
  - **supported_usages** — List of supported usage types.
  - **folder_parent_id** — Parent folder identifier (if in a folder).
  - **folder_path** — Path of folder names.
  - **access_info_json** — JSON-encoded access information.
- **has_more** — Whether another page of results is available.
- **next_cursor** — Cursor to use for the next page when `has_more` is true.
