# elevenlabs_resource_share

Shares a voice, agent, or other resource in ElevenLabs with another user by email and role. Use this to grant access to a resource for a specific email and role.

## Example Usage

```hcl
resource "elevenlabs_voice" "narrator" {
  name  = "Narrator"
  files = ["./samples/narrator.mp3"]
}

resource "elevenlabs_resource_share" "collab" {
  resource_id   = elevenlabs_voice.narrator.id
  resource_type = "voice"
  email         = "collaborator@example.com"
  role          = "viewer"
}
```

## Argument Reference

- **resource_id** (Required) — Identifier of the resource to share (voice, agent, etc.).
- **resource_type** (Required) — Type of resource: `voice`, `agent`, or other supported type.
- **email** (Required) — Email address of the user to share with.
- **role** (Required) — Role to grant (e.g. `viewer`, `editor`).

## Attribute Reference

- **id** — The share identifier (set by the API).
- **resource_id** — Resource identifier.
- **resource_type** — Resource type.
- **email** — Shared user email.
- **role** — Granted role.

## Import

Import by share identifier (from the ElevenLabs app or API). Format may be composite (e.g. resource_id and email).

```bash
terraform import elevenlabs_resource_share.collab <share_id>
```
