# elevenlabs_convai_mcp_tool_approval

Manages Conversational AI Model Context Protocol tool approvals for a specific Model Context Protocol server and tool pair.

## Example Usage

```hcl
resource "elevenlabs_convai_mcp_tool_approval" "lookup" {
  mcp_server_id    = elevenlabs_convai_mcp_server.main.id
  tool_name        = "lookup"
  tool_description = "Lookup tool"
  input_schema     = jsonencode({ type = "object" })
  approval_policy  = "auto_approved"
}
```

## Argument Reference

- `mcp_server_id` (Required) - The Model Context Protocol server identifier that owns the tool.
- `tool_name` (Required) - The name of the Model Context Protocol tool to approve.
- `tool_description` (Required) - Description of the Model Context Protocol tool.
- `input_schema` (Optional) - JSON-encoded input schema for the tool.
- `approval_policy` (Optional) - Tool-level approval policy (`auto_approved` or `requires_approval`).

## Attribute Reference

- `id` - Composite identifier in the format `mcp_server_id:tool_name`.

## Import

Use the Model Context Protocol server identifier from `elevenlabs_convai_mcp_servers` and the tool name from your Model Context Protocol server configuration (tools list).

Tool approvals can be imported using the composite ID:

```bash
terraform import elevenlabs_convai_mcp_tool_approval.lookup mcp-123:lookup
```