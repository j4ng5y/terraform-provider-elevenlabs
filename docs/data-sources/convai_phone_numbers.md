# elevenlabs_convai_phone_numbers

Lists Conversational AI phone numbers configured in your ElevenLabs workspace. Use this to reference phone number identifiers and assignment.

## Example Usage

```hcl
data "elevenlabs_convai_phone_numbers" "all" {}

output "phone_number_ids" {
  value = [for p in data.elevenlabs_convai_phone_numbers.all.phone_numbers : p.phone_number_id]
}
```

## Argument Reference

No configurable arguments.

## Attribute Reference

- **phone_numbers** — List of phone numbers. Each object has:
  - **phone_number_id** — Phone number identifier.
  - **phone_number** — E.164 or display number.
  - **telephony_provider** — Provider name.
  - **label** — Optional label.
  - **supports_inbound** — Whether inbound calls are supported.
  - **supports_outbound** — Whether outbound calls are supported.
  - **assigned_agent_id** — Identifier of the assigned Conversational AI agent.
  - **assigned_agent_name** — Name of the assigned agent.
  - **provider_config_json** — JSON-encoded provider configuration.
  - **outbound_trunk_json** — JSON-encoded outbound trunk configuration.
  - **inbound_trunk_json** — JSON-encoded inbound trunk configuration.
  - **livekit_stack_json** — JSON-encoded LiveKit stack configuration (if used).
