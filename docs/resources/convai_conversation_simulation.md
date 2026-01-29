# elevenlabs_convai_conversation_simulation

Simulates a conversation with an ElevenLabs Conversational AI agent. Use this to test agent behavior with custom chat history and optional configuration overrides without making real calls.

## Example Usage

```hcl
resource "elevenlabs_convai_agent" "support" {
  name = "Support"
  # ... agent configuration
}

resource "elevenlabs_convai_conversation_simulation" "test" {
  agent_id = elevenlabs_convai_agent.support.id

  chat_history {
    role    = "user"
    content = "What are your opening hours?"
  }
  chat_history {
    role    = "assistant"
    content = "We're open 9am to 5pm Monday to Friday."
  }
  chat_history {
    role    = "user"
    content = "Do you offer weekend support?"
  }

  agent_configuration = {
    "custom_setting" = "value"
  }
}

output "simulated_messages" {
  value = elevenlabs_convai_conversation_simulation.test.simulated_conversation
}

output "analysis" {
  value = elevenlabs_convai_conversation_simulation.test.analysis
}
```

## Argument Reference

- **agent_id** (Required) — Identifier of the Conversational AI agent to simulate.
- **chat_history** (Required) — List of messages to seed the conversation. Each block supports:
  - **role** (Required) — Role of the speaker: `user` or `assistant`.
  - **content** (Required) — Message text.
- **agent_configuration** (Optional) — Map of string key-value pairs to override agent configuration during the simulation.

## Attribute Reference

- **simulated_conversation** — List of messages produced by the simulation. Each object has:
  - **role** — Role of the speaker.
  - **content** — Message text.
  - **timestamp** — Time of the message.
- **analysis** — Summary of the simulation run:
  - **goal_achieved** — Whether the simulated conversation met the test goal.
  - **total_duration_ms** — Total duration in milliseconds.
  - **number_of_turns** — Number of turns in the simulated conversation.
  - **summary** — Text summary of the run.

This resource does not support import; it is used for one-off or repeated simulations and does not represent a persistent object in the API.
