# elevenlabs_pronunciation_dictionary_rules

Adds or removes rules from an existing pronunciation dictionary in ElevenLabs. Use this to update a dictionary without replacing it (e.g. add or remove alias or phoneme rules).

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

# Add more rules to the same dictionary
resource "elevenlabs_pronunciation_dictionary_rules" "add" {
  dictionary_id = elevenlabs_pronunciation_dictionary.brand.id
  action        = "add"
  rules {
    type             = "phoneme"
    string_to_replace = "Terraform"
    phoneme          = "tɛrəfɔrm"
    alphabet         = "ipa"
  }
}
```

## Argument Reference

- **dictionary_id** (Required) — Identifier of the pronunciation dictionary to modify (from `elevenlabs_pronunciation_dictionary` or `elevenlabs_pronunciation_dictionaries`).
- **action** (Required) — Either `add` or `remove` for the given rules.
- **rules** (Required) — List of rule blocks. Each block supports:
  - **type** (Required) — `alias` or `phoneme`.
  - **string_to_replace** (Required) — Text to replace.
  - **alias** (Optional) — Replacement for alias rules.
  - **phoneme** (Optional) — Phonetic form for phoneme rules.
  - **alphabet** (Optional) — Alphabet (e.g. `ipa`) for phoneme rules.

## Attribute Reference

This resource does not export attributes; it performs an update on the dictionary.

## Import

This resource is used to modify an existing dictionary. Import is not typically used; manage the dictionary with `elevenlabs_pronunciation_dictionary` and use this resource for incremental rule changes.
