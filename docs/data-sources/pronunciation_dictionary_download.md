# elevenlabs_pronunciation_dictionary_download

Downloads an ElevenLabs pronunciation dictionary PLS file to a local path. Use this to export a dictionary by identifier and optional version.

## Example Usage

```hcl
data "elevenlabs_pronunciation_dictionary_download" "brand" {
  dictionary_id = "dict_abc123"
  version_id    = "ver_xyz789"  # omit for latest version
  output_path   = "./dictionaries/brand.pls"
}

output "file_name" {
  value = data.elevenlabs_pronunciation_dictionary_download.brand.file_name
}

output "file_size" {
  value = data.elevenlabs_pronunciation_dictionary_download.brand.file_size
}
```

## Argument Reference

- **dictionary_id** (Required) — Identifier of the pronunciation dictionary to download.
- **version_id** (Optional) — Version identifier of the dictionary. Omit to use the latest version.
- **output_path** (Required) — Local path where the PLS file will be saved.

## Attribute Reference

- **file_name** — Name of the downloaded file.
- **file_size** — Size of the file in bytes.
- **downloaded_at** — Timestamp when the file was downloaded.
