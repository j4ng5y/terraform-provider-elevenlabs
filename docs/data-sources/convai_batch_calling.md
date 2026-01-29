# elevenlabs_convai_batch_calling

Lists Conversational AI batch calling requests in your ElevenLabs workspace. Use this to inspect batch call status and counts.

## Example Usage

```hcl
data "elevenlabs_convai_batch_calling" "all" {}

output "batch_calls" {
  value = data.elevenlabs_convai_batch_calling.all.batch_calls
}
```

## Argument Reference

No configurable arguments.

## Attribute Reference

- **batch_calls** — List of batch calling requests. Each object has:
  - **batch_id** — Batch identifier.
  - **agent_id** — Conversational AI agent identifier.
  - **phone_number_id** — Phone number identifier used for the batch.
  - **status** — Batch status (e.g. pending, completed, failed).
  - **total_calls** — Total number of calls in the batch.
  - **completed_calls** — Number of completed calls.
  - **failed_calls** — Number of failed calls.
  - **created_at** — When the batch was created (ISO 8601).
