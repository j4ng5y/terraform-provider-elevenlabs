# elevenlabs_pronunciation_dictionary_update

Updates metadata (name, archived status) of an existing pronunciation dictionary in ElevenLabs. Use this to rename or archive a dictionary without changing its rules.

## Example Usage

```hcl
resource "elevenlabs_pronunciation_dictionary" "brand" {
  name = "Brand Terms"
  rules {
    type             = "alias"
    string_to_replace = "Acme"
    alias            = "ACK-mee"
  }
}

resource "elevenlabs_pronunciation_dictionary_update" "archive" {
  id       = elevenlabs_pronunciation_dictionary.brand.id
  name     = "Brand Terms (Legacy)"
  archived = true
}
```

## Argument Reference

- **id** (Required) — Identifier of the pronunciation dictionary to update (from `elevenlabs_pronunciation_dictionary` or `elevenlabs_pronunciation_dictionaries`).
- **name** (Optional) — New name for the dictionary.
- **archived** (Optional) — Whether to archive the dictionary.

## Attribute Reference

- **id** — The dictionary identifier.
- **name** — Updated name.
- **archived** — Archived status.
- **version_id** — Version identifier after the update (computed).

## Import

Import by dictionary identifier.

```bash
terraform import elevenlabs_pronunciation_dictionary_update.archive <dictionary_id>
```
