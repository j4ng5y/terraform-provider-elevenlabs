# elevenlabs_pvc_voice

Creates and manages a Professional Voice Cloning voice in ElevenLabs. These voices are trained on your samples and support verification and fine-tuning. Add samples with `elevenlabs_pvc_voice_sample` after creating the voice.

## Example Usage

```hcl
# Create a Professional Voice Cloning voice (training starts when samples are added)
resource "elevenlabs_pvc_voice" "corporate" {
  name        = "Corporate Narrator"
  language    = "en"
  description = "Voice for internal training and onboarding videos."
  labels = {
    "department" = "HR"
    "quality"    = "enterprise"
  }
}

# Add training samples via elevenlabs_pvc_voice_sample
resource "elevenlabs_pvc_voice_sample" "sample_1" {
  voice_id  = elevenlabs_pvc_voice.corporate.id
  file_path = "./training_samples/sample1.wav"
}

resource "elevenlabs_pvc_voice_sample" "sample_2" {
  voice_id  = elevenlabs_pvc_voice.corporate.id
  file_path = "./training_samples/sample2.wav"
}
```

## Argument Reference

- **name** (Required) — Name of the Professional Voice Cloning voice.
- **language** (Required) — Language code (e.g. `en`, `es`, `fr`).
- **description** (Optional) — Description of the voice.
- **labels** (Optional) — Map of string labels for organization.
- **settings** (Optional) — Playback defaults (stability, similarity_boost, etc.).

## Attribute Reference

- **id** — The Professional Voice Cloning voice identifier (set by the API).
- **name** — Name of the voice.
- **language** — Language code.
- **description** — Description of the voice.
- **labels** — Labels assigned to the voice.
- **state** — Current training/processing state.
- **verification** — Verification status of the voice.
- **settings** — Playback settings.

## Import

Import by Professional Voice Cloning voice identifier (from the ElevenLabs app or the `elevenlabs_pvc_voices` data source):

```bash
terraform import elevenlabs_pvc_voice.corporate <pvc_voice_id>
```
