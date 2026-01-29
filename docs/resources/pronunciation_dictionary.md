# elevenlabs_pronunciation_dictionary

Creates and manages a pronunciation dictionary in ElevenLabs. Use this to define custom pronunciations (alias or phoneme rules) for consistent text-to-speech output.

## Example Usage

```hcl
# Create a dictionary with inline rules (alias and phoneme)
resource "elevenlabs_pronunciation_dictionary" "brand" {
  name        = "Brand Terms"
  description = "Custom pronunciations for brand and product names."
  rules {
    type             = "alias"
    string_to_replace = "Acme"
    alias            = "ACK-mee"
  }
  rules {
    type             = "phoneme"
    string_to_replace = "Terraform"
    phoneme          = "tɛrəfɔrm"
    alphabet         = "ipa"
  }
}

# Create from a .pls file
resource "elevenlabs_pronunciation_dictionary" "from_file" {
  name        = "From file"
  description = "Loaded from PLS file."
  file_path   = "./dictionaries/custom.pls"
}
```

## Argument Reference

- **name** (Required) — Name of the pronunciation dictionary.
- **description** (Optional) — Short description of the dictionary.
- **file_path** (Optional) — Path to a .pls file. Mutually exclusive with **rules**. Use either file_path or rules, not both.
- **rules** (Optional) — List of pronunciation rules. Each block supports:
  - **type** (Required) — Rule type: `alias` or `phoneme`.
  - **string_to_replace** (Required) — The text to replace (e.g. word or phrase).
  - **alias** (Optional) — Replacement text for alias rules (how to say it).
  - **phoneme** (Optional) — Phonetic representation for phoneme rules.
  - **alphabet** (Optional) — Phonetic alphabet (e.g. `ipa`) for phoneme rules.

## Attribute Reference

- **id** — The dictionary identifier (set by the API).
- **name** — Name of the dictionary.
- **description** — Description of the dictionary.
- **latest_version_id** — Identifier of the latest version of the dictionary (used when updating rules via `elevenlabs_pronunciation_dictionary_update` or `elevenlabs_pronunciation_dictionary_rules`).
- **file_path** — Path used when creating from file.
- **rules** — Inline rules (type, string_to_replace, alias, phoneme, alphabet).

## Import

Import by dictionary identifier (from the ElevenLabs dashboard or the `elevenlabs_pronunciation_dictionaries` data source).

```bash
terraform import elevenlabs_pronunciation_dictionary.brand <dictionary_id>
```
