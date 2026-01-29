# elevenlabs_convai_agent_test

Creates and manages a Conversational AI agent test in ElevenLabs. Use this to define unit tests for agents (e.g. success conditions and chat history).

## Example Usage

```hcl
resource "elevenlabs_convai_agent_test" "greeting" {
  name              = "Greeting test"
  success_condition  = "Agent says hello and asks how they can help."
}
```

## Argument Reference

- **name** (Required) — Name of the agent test.
- **success_condition** (Required) — Description or condition that defines when the test passes (e.g. expected behavior or outcome).

## Attribute Reference

- **id** — The test identifier (set by the API).
- **name** — Name of the test.
- **success_condition** — Success condition.

## Import

Import by test identifier (from the ElevenLabs Conversational AI dashboard or API).

```bash
terraform import elevenlabs_convai_agent_test.greeting <test_id>
```
