# elevenlabs_project

Creates and manages a Studio long-form project in ElevenLabs. Use this for podcasts, audiobooks, and other multi-paragraph content with configurable default model and voices.

## Example Usage

```hcl
# Create a project with default model and paragraph voice
resource "elevenlabs_voice" "narrator" {
  name  = "Narrator"
  files = ["./samples/narrator.mp3"]
}

resource "elevenlabs_project" "podcast" {
  name                      = "Weekly Podcast"
  default_model_id          = "eleven_multilingual_v2"
  default_paragraph_voice_id = elevenlabs_voice.narrator.id
}

# Optional: set a different voice for titles
resource "elevenlabs_voice" "host" {
  name  = "Host"
  files = ["./samples/host.mp3"]
}

resource "elevenlabs_project" "show" {
  name                       = "Interview Show"
  default_model_id           = "eleven_multilingual_v2"
  default_paragraph_voice_id = elevenlabs_voice.narrator.id
  default_title_voice_id      = elevenlabs_voice.host.id
}
```

## Argument Reference

- **name** (Required) — Name of the Studio project.
- **default_model_id** (Optional) — Default text-to-speech model identifier (e.g. `eleven_multilingual_v2`). Use the `elevenlabs_models` data source to list identifiers.
- **default_paragraph_voice_id** (Optional) — Default voice identifier for paragraph content.
- **default_title_voice_id** (Optional) — Default voice identifier for titles and headers.

## Attribute Reference

- **id** — The project identifier (set by the API).
- **name** — Name of the project.
- **default_model_id** — Default text-to-speech model identifier.
- **default_paragraph_voice_id** — Default paragraph voice identifier.
- **default_title_voice_id** — Default title voice identifier.
- **state** — Current project state (e.g. `default`).

## Import

Import by project identifier (from the ElevenLabs Studio or the `elevenlabs_projects` data source):

```bash
terraform import elevenlabs_project.podcast <project_id>
```
