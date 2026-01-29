# elevenlabs_voice_sample

Adds or removes an audio sample for an existing custom cloned voice in ElevenLabs. Use this to add more reference samples to a voice after creation or to manage individual samples.

## Example Usage

```hcl
resource "elevenlabs_voice" "narrator" {
  name  = "Narrator"
  files = ["./samples/initial.mp3"]
}

# Add another sample to the same voice
resource "elevenlabs_voice_sample" "extra" {
  voice_id  = elevenlabs_voice.narrator.id
  file_path = "./samples/additional.wav"
}
```

## Argument Reference

- **voice_id** (Required) — Identifier of the voice to add the sample to. Use the identifier from an `elevenlabs_voice` resource or the `elevenlabs_voices` data source.
- **file_path** (Required) — Local path to the audio file (e.g. WAV, MP3) to upload as a sample.

## Attribute Reference

- **id** — The sample identifier (set by the API).
- **voice_id** — The voice identifier this sample belongs to.
- **file_path** — The path that was used to upload the file.
- **file_name** — The name of the uploaded file as stored by the API.

## Import

Import by voice identifier and sample identifier in the format `voice_id/sample_id`. You can find identifiers in the ElevenLabs dashboard or via the `elevenlabs_voices` data source (voice) and the API or dashboard (sample).

```bash
terraform import elevenlabs_voice_sample.extra <voice_id>/<sample_id>
```
