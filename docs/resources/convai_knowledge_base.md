# elevenlabs_convai_knowledge_base

Creates and manages a Conversational AI knowledge base in ElevenLabs. Knowledge bases provide context (from a URL, inline content, or a file) that agents can use when answering questions.

## Example Usage

```hcl
# Create from a URL
resource "elevenlabs_convai_knowledge_base" "docs" {
  name = "Product Docs"
  url  = "https://example.com/docs"
}

# Create from inline content
resource "elevenlabs_convai_knowledge_base" "faq" {
  name    = "FAQ"
  content = "Q: What are your hours? A: 9am–5pm EST."
}

# Create from a local file
resource "elevenlabs_convai_knowledge_base" "policy" {
  name      = "Policy"
  file_path = "./content/policy.txt"
}
```

## Argument Reference

- **name** (Required) — Name of the knowledge base.
- **url** (Optional) — URL to fetch content from. One of **url**, **content**, or **file_path** must be provided at creation.
- **content** (Optional) — Inline text content for the knowledge base.
- **file_path** (Optional) — Local file path to upload as knowledge base content.

## Attribute Reference

- **id** — The knowledge base identifier (set by the API).
- **name** — Name of the knowledge base.
- **url** — URL used for content (if set).
- **content** — Inline content (if set).
- **file_path** — File path used (if set).
- **type** — Type of the knowledge base (e.g. url, file, content).
- **status** — Current processing or sync status.

## Import

Import by knowledge base identifier (from the ElevenLabs Conversational AI dashboard or the `elevenlabs_convai_knowledge_bases` data source).

```bash
terraform import elevenlabs_convai_knowledge_base.docs <knowledge_base_id>
```
