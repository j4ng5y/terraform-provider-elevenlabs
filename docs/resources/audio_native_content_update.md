# elevenlabs_audio_native_content_update

Updates content for an Audio Native project in ElevenLabs. Use this to change the audio file or the voice and model used for text-to-speech in an existing Audio Native project.

## Example Usage

```hcl
resource "elevenlabs_voice" "narrator" {
  name  = "Narrator"
  files = ["./samples/reference.mp3"]
}

resource "elevenlabs_audio_native_content_update" "refresh" {
  project_id = "proj_abc123"
  file_path  = "./content/updated_script.mp3"
  voice_id   = elevenlabs_voice.narrator.id
  model_id   = "eleven_multilingual_v2"
}
```

## Argument Reference

- **project_id** (Required) — Identifier of the Audio Native project to update.
- **file_path** (Optional) — Path to the new audio file to use for the project.
- **voice_id** (Optional) — Voice identifier to use for text-to-speech.
- **model_id** (Optional) — Model identifier to use for text-to-speech (e.g. `eleven_multilingual_v2`).

## Attribute Reference

This resource does not export computed attributes; it performs an update action. State reflects the arguments you set (`project_id`, `file_path`, `voice_id`, `model_id`).

This resource does not support import; it represents an update operation rather than a persistent object with a stable identifier.
