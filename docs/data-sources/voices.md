# elevenlabs_voices

Returns the list of voices in your ElevenLabs account (cloned and premade). Use this to reference voice identifiers in projects or to inspect existing voices.

## Example Usage

```hcl
# List all voices
data "elevenlabs_voices" "all" {}

# Reference a voice by identifier in a project
resource "elevenlabs_project" "podcast" {
  name                      = "Podcast"
  default_model_id          = "eleven_multilingual_v2"
  default_paragraph_voice_id = data.elevenlabs_voices.all.voices[0].voice_id
}

# Find a voice by name
locals {
  narrator_id = [for v in data.elevenlabs_voices.all.voices : v.voice_id if v.name == "Narrator"][0]
}
```

## Argument Reference

There are no arguments for this data source.

## Attribute Reference

- **voices** — List of voice objects, each with:
  - **voice_id** — Unique voice identifier.
  - **name** — Display name.
  - **category** — Voice category (e.g. `cloned`, `premade`).
  - **description** — Description (if set).
  - **labels** — Labels (if set).
  - **settings** — Playback settings (stability, similarity_boost, etc.).
