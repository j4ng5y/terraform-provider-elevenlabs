# elevenlabs_convai_secret

Creates and manages a secret in ElevenLabs for use by Conversational AI agents (e.g. API keys or tokens that tools need). The secret value is stored securely and is sensitive in Terraform state.

## Example Usage

```hcl
resource "elevenlabs_convai_secret" "api_key" {
  name  = "External API Key"
  value = "your-secret-value"
}
```

## Argument Reference

- **name** (Required) — Display name of the secret (e.g. "Stripe API Key").
- **value** (Required) — The secret value. Stored as sensitive; avoid committing it in plain text (use a variable or environment source).

## Attribute Reference

- **id** — The secret identifier (set by the API).
- **name** — Name of the secret.
- **value** — The secret value (sensitive; may be omitted or masked in plan/state output).

## Import

Import by secret identifier (from the ElevenLabs Conversational AI dashboard or the `elevenlabs_convai_secrets` data source).

```bash
terraform import elevenlabs_convai_secret.api_key <secret_id>
```
