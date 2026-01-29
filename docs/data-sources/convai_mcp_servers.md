# elevenlabs_convai_mcp_servers

Lists Model Context Protocol (MCP) servers configured for Conversational AI in your ElevenLabs workspace. Use this to reference server identifiers and status.

## Example Usage

```hcl
data "elevenlabs_convai_mcp_servers" "all" {}

output "mcp_server_ids" {
  value = [for s in data.elevenlabs_convai_mcp_servers.all.mcp_servers : s.mcp_server_id]
}
```

## Argument Reference

No configurable arguments.

## Attribute Reference

- **mcp_servers** — List of MCP servers. Each object has:
  - **mcp_server_id** — MCP server identifier.
  - **name** — Server name.
  - **description** — Server description.
  - **server_url** — Server URL.
  - **status** — Connection or configuration status.
  - **last_connected** — When the server was last connected (ISO 8601).
