# elevenlabs_workspace_invites

Lists pending workspace invites in your ElevenLabs workspace. Use this to inspect invite status and roles.

## Example Usage

```hcl
data "elevenlabs_workspace_invites" "all" {}

output "pending_invites" {
  value = [for i in data.elevenlabs_workspace_invites.all.invites : i.email if i.status == "pending"]
}
```

## Argument Reference

No configurable arguments.

## Attribute Reference

- **invites** — List of workspace invites. Each object has:
  - **email** — Email address invited.
  - **role** — Role assigned to the invite.
  - **status** — Invite status (e.g. pending, accepted).
  - **invited_at** — When the invite was sent (ISO 8601).
