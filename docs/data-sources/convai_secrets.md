# elevenlabs_convai_secrets

Lists Conversational AI secrets configured in your ElevenLabs workspace. Use this to reference secret identifiers (secret values are not exposed).

## Example Usage

```hcl
data "elevenlabs_convai_secrets" "all" {}

output "secret_names" {
  value = [for s in data.elevenlabs_convai_secrets.all.secrets : s.name]
}
```

## Argument Reference

No configurable arguments.

## Attribute Reference

- **secrets** — List of Conversational AI secrets. Each object has:
  - **secret_id** — Secret identifier.
  - **name** — Secret name (e.g. display name or key name).
