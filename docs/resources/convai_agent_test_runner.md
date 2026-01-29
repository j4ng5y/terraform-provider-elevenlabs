# elevenlabs_convai_agent_test_runner

Runs Conversational AI agent tests in ElevenLabs. Use this to execute one or more agent tests with optional configuration overrides and inspect pass/fail results.

## Example Usage

```hcl
resource "elevenlabs_convai_agent" "support" {
  name = "Support"
  # ... agent configuration
}

resource "elevenlabs_convai_agent_test" "greeting" {
  agent_id = elevenlabs_convai_agent.support.id
  name     = "Greeting test"
  # ... test configuration
}

resource "elevenlabs_convai_agent_test_runner" "run" {
  agent_id = elevenlabs_convai_agent.support.id
  test_ids = [elevenlabs_convai_agent_test.greeting.id]

  agent_configuration = {
    "custom_setting" = "value"
  }
}

output "test_status" {
  value = elevenlabs_convai_agent_test_runner.run.status
}

output "test_results" {
  value = elevenlabs_convai_agent_test_runner.run.results
}
```

## Argument Reference

- **agent_id** (Required) — Identifier of the Conversational AI agent to run tests for.
- **test_ids** (Required) — List of test identifiers to execute (from `elevenlabs_convai_agent_test` or `elevenlabs_convai_agents`).
- **agent_configuration** (Optional) — Map of string key-value pairs to override agent configuration during the test run.

## Attribute Reference

- **test_invocation_id** — Identifier of the test invocation.
- **status** — Status of the test run (e.g. completed, failed).
- **results** — List of per-test results. Each object has:
  - **test_id** — Identifier of the test.
  - **status** — Status of that test.
  - **passed** — Whether the test passed.
  - **message** — Optional message (e.g. error or note).
  - **duration_ms** — Duration of the test in milliseconds.
- **started_at** — When the run started (ISO 8601).
- **completed_at** — When the run completed (ISO 8601).

This resource does not support import; it represents a test run rather than a persistent object.
