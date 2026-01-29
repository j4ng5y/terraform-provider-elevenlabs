# elevenlabs_convai_conversations

Lists Conversational AI conversations in your ElevenLabs workspace. Use this to reference conversation identifiers and associated agents.

## Example Usage

```hcl
data "elevenlabs_convai_conversations" "all" {}

output "conversation_ids" {
  value = [for c in data.elevenlabs_convai_conversations.all.conversations : c.conversation_id]
}
```

## Argument Reference

No configurable arguments.

## Attribute Reference

- **conversations** — List of conversations. Each object has:
  - **conversation_id** — Conversation identifier.
  - **name** — Conversation name (if set).
  - **agent_id** — Identifier of the agent used in the conversation.
  - **agent_name** — Name of the agent.
  - **created_at** — When the conversation was created (ISO 8601).
