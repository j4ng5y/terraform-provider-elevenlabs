# elevenlabs_workspace_groups

Lists workspace user groups in your ElevenLabs workspace. Use this to reference group identifiers for membership or permissions.

## Example Usage

```hcl
data "elevenlabs_workspace_groups" "all" {}

output "group_ids" {
  value = [for g in data.elevenlabs_workspace_groups.all.groups : g.group_id]
}
```

## Argument Reference

No configurable arguments.

## Attribute Reference

- **groups** — List of workspace user groups. Each object has:
  - **group_id** — Group identifier.
  - **name** — Group name.
