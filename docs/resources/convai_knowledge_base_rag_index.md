# elevenlabs_convai_knowledge_base_rag_index

Manages a retrieval-augmented generation index for a Conversational AI knowledge base document.

## Example Usage

```hcl
resource "elevenlabs_convai_knowledge_base" "kb" {
  name    = "KB"
  content = "Hello"
}

resource "elevenlabs_convai_knowledge_base_rag_index" "rag" {
  documentation_id = elevenlabs_convai_knowledge_base.kb.id
  model            = "e5_mistral_7b_instruct"
}
```

## Argument Reference

- `documentation_id` (Required) - Knowledge base document identifier to index.
- `model` (Required) - Embedding model to use (`e5_mistral_7b_instruct` or `multilingual_e5_large_instruct`).

## Attribute Reference

- `id` - Retrieval-augmented generation index identifier for the document and model.
- `status` - Index status (`created`, `processing`, `failed`, `succeeded`, etc.).
- `progress_percentage` - Indexing progress percentage.
- `used_bytes` - Storage consumed by the index.

## Import

Use the knowledge base document identifier from `elevenlabs_convai_knowledge_bases` (or the knowledge base resource) and the retrieval-augmented generation index identifier from the knowledge base retrieval-augmented generation index list endpoint.

Retrieval-augmented generation indexes can be imported using the composite identifier:

```bash
terraform import elevenlabs_convai_knowledge_base_rag_index.rag kb-123:rag-123
```