# elevenlabs_convai_conversation

Imports and manages a Conversational AI conversation in ElevenLabs. Use this to reference an existing conversation (e.g. from the dashboard or API) and optionally set its name and agent.

## Example Usage

```hcl
resource "elevenlabs_convai_agent" "support" {
  name   = "Support"
  prompt = "You are a helpful support agent."
}

resource "elevenlabs_convai_conversation" "imported" {
  conversation_id = "conv_abc123"
  agent_id        = elevenlabs_convai_agent.support.id
  name            = "Support thread 1"
}
```

## Argument Reference

- **conversation_id** (Required) — Unique identifier of the conversation (from the ElevenLabs Conversational AI dashboard or API).
- **agent_id** (Required) — Identifier of the agent this conversation belongs to (from `elevenlabs_convai_agent` or `elevenlabs_convai_agents`).
- **name** (Optional) — Display name for the conversation.

## Attribute Reference

- **conversation_id** — The conversation identifier.
- **agent_id** — The agent identifier.
- **name** — Conversation name (computed if not set).
- **created_at** — Creation timestamp (computed).

## Import

Import by conversation identifier.

```bash
terraform import elevenlabs_convai_conversation.imported <conversation_id>
```
