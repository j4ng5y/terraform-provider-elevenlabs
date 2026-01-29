# elevenlabs_pronunciation_dictionaries

Returns the list of pronunciation dictionaries in your ElevenLabs account. Use this to reference dictionary identifiers or inspect existing dictionaries.

## Example Usage

```hcl
data "elevenlabs_pronunciation_dictionaries" "all" {}

# Reference a dictionary by name
locals {
  brand_dict_id = [for d in data.elevenlabs_pronunciation_dictionaries.all.dictionaries : d.id if d.name == "Brand Terms"][0]
}
```

## Argument Reference

There are no arguments for this data source.

## Attribute Reference

- **dictionaries** — List of dictionary objects, each with:
  - **id** — Dictionary identifier.
  - **name** — Dictionary name.
  - **description** — Description (if set).
  - **latest_version_id** — Identifier of the latest version.
