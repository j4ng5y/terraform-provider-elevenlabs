# elevenlabs_convai_agent_duplicate

Duplicates an existing Conversational AI agent in ElevenLabs. Use this to create a copy of an agent (e.g. for staging or variants) with an optional new name.

## Example Usage

```hcl
resource "elevenlabs_convai_agent" "support" {
  name   = "Support Bot"
  prompt = "You are a helpful support agent."
}

resource "elevenlabs_convai_agent_duplicate" "staging" {
  source_agent_id = elevenlabs_convai_agent.support.id
  new_agent_name = "Support Bot (Staging)"
}
```

## Argument Reference

- **source_agent_id** (Required) — Identifier of the agent to duplicate (from `elevenlabs_convai_agent` or `elevenlabs_convai_agents`).
- **new_agent_name** (Optional) — Name for the duplicated agent. If omitted, a default name may be applied.

## Attribute Reference

- **source_agent_id** — The source agent identifier.
- **new_agent_name** — Name set for the new agent.
- **new_agent_id** — Identifier of the newly created agent (computed).
- **new_agent_name_get** — Name of the new agent as returned by the API (computed).
- **created_at** — Creation timestamp of the new agent (computed).

## Import

This resource creates a new agent; it does not support import. Manage the duplicated agent with `elevenlabs_convai_agent` using the `new_agent_id` after creation.
