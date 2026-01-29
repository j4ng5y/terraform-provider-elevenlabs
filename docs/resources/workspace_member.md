# elevenlabs_workspace_member

Manages the permission level of an existing workspace member in ElevenLabs. Use this to change a user’s role (e.g. from member to admin). The user must already be in the workspace (e.g. via an invite).

## Example Usage

```hcl
# Set a member's permission (user already in workspace)
resource "elevenlabs_workspace_member" "admin" {
  id                  = "user_abc123"
  workspace_permission = "workspace_admin"
}
```

## Argument Reference

- **id** (Required) — User identifier of the workspace member (from the ElevenLabs workspace or `elevenlabs_workspace_members`).
- **workspace_permission** (Required) — Permission level: `workspace_member`, `workspace_admin`, or `admin`.

## Attribute Reference

- **id** — The user identifier.
- **email** — Email of the member (computed).
- **workspace_permission** — Current permission level.

## Import

Import by the user identifier of the workspace member.

```bash
terraform import elevenlabs_workspace_member.admin <user_id>
```
