# elevenlabs_convai_agents

Returns the list of Conversational AI agents in your ElevenLabs account. Use this to reference agent identifiers in other resources or outputs.

## Example Usage

```hcl
data "elevenlabs_convai_agents" "all" {}

# Reference the first agent
output "first_agent_id" {
  value = data.elevenlabs_convai_agents.all.agents[0].id
}

# Find an agent by name
locals {
  support_id = [for a in data.elevenlabs_convai_agents.all.agents : a.id if a.name == "Support Bot"][0]
}
```

## Argument Reference

There are no arguments for this data source.

## Attribute Reference

- **agents** — List of agent objects, each with:
  - **id** — Agent identifier.
  - **name** — Agent display name.
