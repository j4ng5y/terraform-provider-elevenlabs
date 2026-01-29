# elevenlabs_models

Returns the list of available text-to-speech models in ElevenLabs. Use this to choose a `model_id` for voices, projects, and Conversational AI agents.

## Example Usage

```hcl
# Fetch all models
data "elevenlabs_models" "all" {}

# Use a specific model in a project or agent
resource "elevenlabs_project" "podcast" {
  name             = "Podcast"
  default_model_id = "eleven_multilingual_v2"
}

# Find a model by identifier in locals
locals {
  multilingual_v2 = [for m in data.elevenlabs_models.all.models : m.model_id if m.model_id == "eleven_multilingual_v2"][0]
  tts_models      = [for m in data.elevenlabs_models.all.models : m if m.can_do_text_to_speech]
}
```

## Argument Reference

There are no arguments for this data source.

## Attribute Reference

- **models** — List of model objects, each with:
  - **model_id** — Unique model identifier (e.g. `eleven_multilingual_v2`).
  - **name** — Display name.
  - **description** — Short description.
  - **can_do_text_to_speech** — Whether the model supports text-to-speech.
  - **can_do_voice_conversion** — Whether the model supports voice conversion.
