# elevenlabs_voice

Creates and manages a custom cloned voice in ElevenLabs from your audio files. Use this for instant voice cloning from one or more reference samples.

## Example Usage

```hcl
# Clone a voice from a single reference file
resource "elevenlabs_voice" "narrator" {
  name        = "Podcast Narrator"
  description = "Voice for long-form narration."
  files       = ["./samples/reference.mp3"]
}

# Clone with labels and playback settings
resource "elevenlabs_voice" "brand" {
  name        = "Brand Voice"
  description = "Primary voice for marketing content."
  files       = ["./samples/intro.wav", "./samples/outro.wav"]
  labels = {
    "accent"   = "neutral"
    "use_case" = "narrative"
  }
  settings {
    stability        = 0.5
    similarity_boost  = 0.75
    use_speaker_boost = true
  }
}
```

## Argument Reference

- **name** (Required) — Name of the voice.
- **files** (Required) — List of paths to audio files used for cloning (e.g. WAV, MP3). At least one file is required at creation.
- **description** (Optional) — Short description of the voice.
- **labels** (Optional) — Map of string labels (e.g. `accent`, `use_case`) for organization.
- **settings** (Optional) — Playback defaults:
  - **stability** (Optional) — Voice stability (0–1).
  - **similarity_boost** (Optional) — Similarity to the cloned voice (0–1).
  - **style** (Optional) — Style exaggeration (0–1).
  - **use_speaker_boost** (Optional) — Whether to use speaker boost.

## Attribute Reference

- **id** — The voice identifier (set by the API).
- **name** — Name of the voice.
- **description** — Description of the voice.
- **labels** — Labels assigned to the voice.
- **files** — File paths used for cloning.
- **settings** — Computed/default playback settings (stability, similarity_boost, style, use_speaker_boost).

## Import

Import by voice identifier (from the ElevenLabs app or the `elevenlabs_voices` data source):

```bash
terraform import elevenlabs_voice.narrator <voice_id>
```
