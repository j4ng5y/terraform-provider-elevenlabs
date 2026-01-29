# elevenlabs_audio_native

Creates and manages an Audio Native player in ElevenLabs. Use this to generate an embeddable text-to-speech player for websites (HTML snippet, voice, and optional styling).

## Example Usage

```hcl
resource "elevenlabs_voice" "narrator" {
  name  = "Narrator"
  files = ["./samples/narrator.mp3"]
}

resource "elevenlabs_audio_native" "player" {
  name             = "Blog Player"
  file_path        = "./content/article.html"
  voice_id         = elevenlabs_voice.narrator.id
  model_id         = "eleven_multilingual_v2"
  title            = "Article Title"
  author           = "Author Name"
  text_color       = "#333333"
  background_color = "#ffffff"
  auto_convert     = true
}
```

## Argument Reference

- **name** (Required) — Name of the Audio Native player.
- **file_path** (Required) — Local path to the HTML or text file to convert for playback.
- **voice_id** (Optional) — Voice identifier (from `elevenlabs_voice` or `elevenlabs_voices`).
- **model_id** (Optional) — Text-to-speech model identifier (from `elevenlabs_models`).
- **title** (Optional) — Title for the player.
- **author** (Optional) — Author for the player.
- **text_color** (Optional) — Text color (e.g. hex).
- **background_color** (Optional) — Background color (e.g. hex).
- **auto_convert** (Optional) — Whether to auto-convert content.

## Attribute Reference

- **id** — The Audio Native player identifier (set by the API).
- **name** — Name of the player.
- **file_path** — Path used for the content file.
- **voice_id** — Voice identifier.
- **model_id** — Model identifier.
- **title** — Title.
- **author** — Author.
- **text_color** — Text color.
- **background_color** — Background color.
- **auto_convert** — Auto-convert setting.
- **html_snippet** — Generated HTML snippet to embed (computed).
- **status** — Processing status (computed).

## Import

Import by Audio Native player identifier (from the ElevenLabs dashboard).

```bash
terraform import elevenlabs_audio_native.player <audio_native_id>
```
