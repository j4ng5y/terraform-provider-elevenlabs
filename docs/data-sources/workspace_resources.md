# elevenlabs_workspace_resources

Lists workspace resources (voices, projects, agents, etc.) in your ElevenLabs workspace. Use this to discover shared and owned resources.

## Example Usage

```hcl
data "elevenlabs_workspace_resources" "all" {}

output "shared_voices" {
  value = [for r in data.elevenlabs_workspace_resources.all.resources : r.name if r.resource_type == "voice" && r.shared]
}
```

## Argument Reference

No configurable arguments.

## Attribute Reference

- **resources** — List of workspace resources. Each object has:
  - **resource_id** — Resource identifier.
  - **resource_type** — Type of resource (e.g. voice, project, agent).
  - **name** — Resource name.
  - **owner_id** — Owner identifier.
  - **shared** — Whether the resource is shared with the workspace.
