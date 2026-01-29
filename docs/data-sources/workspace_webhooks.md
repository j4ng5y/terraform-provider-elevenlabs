# elevenlabs_workspace_webhooks

Lists workspace webhooks in your ElevenLabs workspace. Use this to reference webhook identifiers and configuration.

## Example Usage

```hcl
data "elevenlabs_workspace_webhooks" "all" {}

output "webhook_urls" {
  value = [for w in data.elevenlabs_workspace_webhooks.all.webhooks : w.url]
}
```

## Argument Reference

No configurable arguments.

## Attribute Reference

- **webhooks** — List of workspace webhooks. Each object has:
  - **webhook_id** — Webhook identifier.
  - **url** — Webhook URL.
  - **events** — List of event types the webhook subscribes to.
  - **secret** — Webhook secret (if configured).
