# elevenlabs_convai_mcp_server

Creates and manages a Model Context Protocol server configuration in ElevenLabs. Model Context Protocol servers expose tools that Conversational AI agents can call.

## Example Usage

```hcl
resource "elevenlabs_convai_mcp_server" "tools" {
  name = "Internal Tools"
  url  = "https://mcp.example.com/tools"
}
```

## Argument Reference

- **name** (Required) — Display name of the Model Context Protocol server.
- **url** (Required) — URL of the Model Context Protocol server endpoint.

## Attribute Reference

- **id** — The server identifier (set by the API).
- **name** — Name of the server.
- **url** — URL of the server.

## Import

Import by Model Context Protocol server identifier (from the ElevenLabs Conversational AI dashboard or the `elevenlabs_convai_mcp_servers` data source).

```bash
terraform import elevenlabs_convai_mcp_server.tools <mcp_server_id>
```
