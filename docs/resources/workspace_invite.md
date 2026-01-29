# elevenlabs_workspace_invite

Creates a workspace invite in ElevenLabs, sending an invitation email to the given address with the specified role.

## Example Usage

```hcl
resource "elevenlabs_workspace_invite" "collaborator" {
  email = "collaborator@example.com"
  role  = "workspace_member"
}

resource "elevenlabs_workspace_invite" "admin" {
  email = "admin@example.com"
  role  = "workspace_admin"
}
```

## Argument Reference

- **email** (Required) — Email address to invite.
- **role** (Required) — Permission level for the invited user: `workspace_member`, `workspace_admin`, or `admin`.

## Attribute Reference

- **email** — The invited email address.
- **role** — The role assigned to the invite.

## Import

Workspace invites are typically identified by email. Import by the invite email if supported by the provider (check provider documentation for exact import format).

```bash
terraform import elevenlabs_workspace_invite.collaborator <invite_id_or_email>
```
