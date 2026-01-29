# elevenlabs_convai_signed_url

Generates a signed URL for an ElevenLabs Conversational AI agent. Use this to embed or link to an agent conversation with authentication.

## Example Usage

```hcl
resource "elevenlabs_convai_agent" "support" {
  name = "Support"
  # ... agent configuration
}

data "elevenlabs_convai_signed_url" "embed" {
  agent_id                 = elevenlabs_convai_agent.support.id
  include_conversation_id  = true
}

output "conversation_signature" {
  value     = data.elevenlabs_convai_signed_url.embed.conversation_signature
  sensitive = true
}

output "conversation_id" {
  value = data.elevenlabs_convai_signed_url.embed.conversation_id
}
```

## Argument Reference

- **agent_id** (Required) — Identifier of the Conversational AI agent to generate a signed URL for.
- **include_conversation_id** (Optional) — Whether to include a conversation identifier in the response. If set to true, the returned `conversation_signature` cannot be reused for another conversation.

## Attribute Reference

- **conversation_signature** — The signed conversation signature used for authentication when starting or continuing a conversation.
- **conversation_id** — The conversation identifier (only populated when `include_conversation_id` is true).
