# elevenlabs_convai_dashboard_settings

Fetches Conversational AI dashboard settings for your ElevenLabs workspace. Use this to read analytics, recording, transcription, and LLM optimization flags.

## Example Usage

```hcl
data "elevenlabs_convai_dashboard_settings" "settings" {}

output "analytics_enabled" {
  value = data.elevenlabs_convai_dashboard_settings.settings.analytics_enabled
}

output "recording_enabled" {
  value = data.elevenlabs_convai_dashboard_settings.settings.recording_enabled
}
```

## Argument Reference

No configurable arguments.

## Attribute Reference

- **analytics_enabled** — Whether analytics are enabled for Conversational AI.
- **recording_enabled** — Whether call recording is enabled.
- **transcription_enabled** — Whether transcription is enabled.
- **llm_optimization_enabled** — Whether LLM optimization is enabled.
