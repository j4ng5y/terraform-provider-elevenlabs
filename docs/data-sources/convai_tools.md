# elevenlabs_convai_tools

Lists Conversational AI tools configured in your ElevenLabs workspace. Use this to reference tool identifiers and configuration.

## Example Usage

```hcl
data "elevenlabs_convai_tools" "all" {}

output "tool_names" {
  value = [for t in data.elevenlabs_convai_tools.all.tools : t.name]
}
```

## Argument Reference

No configurable arguments.

## Attribute Reference

- **tools** — List of Conversational AI tools. Each object has:
  - **tool_id** — Tool identifier.
  - **name** — Tool name.
  - **description** — Tool description.
  - **parameters_json** — JSON-encoded parameter schema.
  - **dependent_agent_ids** — List of agent identifiers that use this tool.
  - **access_info_json** — JSON-encoded access information.
  - **tool_config_json** — JSON-encoded tool configuration.
  - **usage_stats_json** — JSON-encoded usage statistics.
