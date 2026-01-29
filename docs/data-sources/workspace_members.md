# elevenlabs_workspace_members

Lists workspace members in your ElevenLabs workspace. Use this to reference members by identifier or permission.

## Example Usage

```hcl
data "elevenlabs_workspace_members" "all" {}

output "member_ids" {
  value = [for m in data.elevenlabs_workspace_members.all.members : m.user_id]
}
```

## Argument Reference

No configurable arguments.

## Attribute Reference

- **members** — List of workspace members. Each object has:
  - **user_id** — User identifier.
  - **email** — Email address.
  - **workspace_permission** — Permission level in the workspace.
  - **is_invited** — Whether the member is an invited (pending) user.
