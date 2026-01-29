# elevenlabs_shared_voice

Adds a shared voice (from another user or the ElevenLabs library) to your ElevenLabs account. Use this when you have a public user identifier and voice identifier for a shared voice you want to use.

## Example Usage

```hcl
resource "elevenlabs_shared_voice" "community" {
  public_user_id = "public_user_abc123"
  voice_id       = "voice_xyz789"
  name           = "Community Narrator"
}
```

## Argument Reference

- **public_user_id** (Required) — Public user identifier of the user who shared the voice.
- **voice_id** (Required) — Voice identifier of the shared voice.
- **name** (Required) — Name to give the voice in your collection.

## Attribute Reference

- **id** — The shared voice resource identifier (set by the API).
- **public_user_id** — Public user identifier.
- **voice_id** — Voice identifier.
- **name** — Name in your collection.

## Import

Import by shared voice identifier (from the ElevenLabs app or API).

```bash
terraform import elevenlabs_shared_voice.community <shared_voice_id>
```
