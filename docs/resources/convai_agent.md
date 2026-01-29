# elevenlabs_convai_agent

Creates and manages a Conversational AI agent in ElevenLabs. Agents power voice and text conversations with configurable prompts, first message, and language.

## Example Usage

```hcl
# Basic support-style agent
resource "elevenlabs_convai_agent" "support" {
  name          = "Support Bot"
  prompt        = "You are a helpful support agent. Answer questions concisely and suggest checking the docs when relevant."
  first_message = "Hi! How can I help you today?"
  language      = "en"
}

# Agent with a specific text-to-speech model
resource "elevenlabs_convai_agent" "receptionist" {
  name          = "Receptionist"
  prompt        = "You are a friendly receptionist. Greet callers and take brief messages."
  first_message = "Hello, thanks for calling. How may I direct your call?"
  language      = "en"
  model_id      = "eleven_multilingual_v2"
}
```

## Argument Reference

- **name** (Required) — Display name of the agent.
- **prompt** (Required) — System prompt that defines the agent’s behavior and personality.
- **first_message** (Optional) — Initial message the agent says when a conversation starts.
- **language** (Optional) — Language code (e.g. `en`, `es`, `fr`).
- **model_id** (Optional) — Text-to-speech model identifier for the agent’s voice. Use the `elevenlabs_models` data source to list identifiers.

## Attribute Reference

- **id** — The agent identifier (set by the API).

## Import

Import by agent identifier (from the ElevenLabs Conversational AI dashboard or the `elevenlabs_convai_agents` data source):

```bash
terraform import elevenlabs_convai_agent.support <agent_id>
```
