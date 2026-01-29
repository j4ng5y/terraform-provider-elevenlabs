# elevenlabs_convai_tool

Creates and manages a Conversational AI tool in ElevenLabs. Tools can be attached to agents to extend their capabilities (e.g. lookups, API calls).

## Example Usage

```hcl
resource "elevenlabs_convai_tool" "lookup" {
  name        = "Customer Lookup"
  description = "Looks up customer details by email or ID."
}
```

## Argument Reference

- **name** (Required) — Display name of the tool.
- **description** (Required) — Description of what the tool does (used by the agent to decide when to call it).

## Attribute Reference

- **id** — The tool identifier (set by the API).
- **name** — Name of the tool.
- **description** — Description of the tool.

## Import

Import by tool identifier (from the ElevenLabs Conversational AI dashboard or the `elevenlabs_convai_tools` data source).

```bash
terraform import elevenlabs_convai_tool.lookup <tool_id>
```
