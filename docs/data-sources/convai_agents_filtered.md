# elevenlabs_convai_agents_filtered

Lists ElevenLabs Conversational AI agents with filtering and pagination. Use this when you need to search by name, filter by ownership, or include archived agents.

## Example Usage

```hcl
data "elevenlabs_convai_agents_filtered" "support" {
  search               = "Support"
  show_only_owned_agents = true
  archived             = false
  page_size            = 20
}

output "agent_ids" {
  value = [for a in data.elevenlabs_convai_agents_filtered.support.agents : a.id]
}
```

## Argument Reference

- **page_size** (Optional) — Maximum number of agents to return per page.
- **search** (Optional) — Search term to filter agents by name.
- **archived** (Optional) — Whether to include archived agents.
- **show_only_owned_agents** (Optional) — Whether to return only agents owned by the current user.

## Attribute Reference

- **agents** — List of agents matching the filters. Each object has:
  - **id** — Agent identifier.
  - **name** — Agent name.
  - **created_at** — When the agent was created (ISO 8601).
  - **updated_at** — When the agent was last updated (ISO 8601).
