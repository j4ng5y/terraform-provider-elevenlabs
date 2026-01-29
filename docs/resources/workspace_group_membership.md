# elevenlabs_workspace_group_membership

Adds a member to a workspace group in ElevenLabs by email. Use this to assign users to groups for permission management.

## Example Usage

```hcl
data "elevenlabs_workspace_groups" "all" {}

resource "elevenlabs_workspace_group_membership" "support" {
  group_id = data.elevenlabs_workspace_groups.all.groups[0].id
  email    = "support@example.com"
}
```

## Argument Reference

- **group_id** (Required) — Identifier of the workspace group (from `elevenlabs_workspace_groups`).
- **email** (Required) — Email of the user to add to the group.

## Attribute Reference

- **id** — The membership identifier (set by the API).
- **group_id** — Group identifier.
- **email** — Member email.

## Import

Import by membership identifier or composite (group_id and email). Check provider documentation for exact format.

```bash
terraform import elevenlabs_workspace_group_membership.support <membership_id>
```
