# elevenlabs_convai_whatsapp_accounts

Lists Conversational AI WhatsApp accounts configured in your ElevenLabs workspace. Use this to reference business and phone number identifiers and assigned agents.

## Example Usage

```hcl
data "elevenlabs_convai_whatsapp_accounts" "all" {}

output "business_account_ids" {
  value = [for a in data.elevenlabs_convai_whatsapp_accounts.all.whatsapp_accounts : a.business_account_id]
}
```

## Argument Reference

No configurable arguments.

## Attribute Reference

- **whatsapp_accounts** — List of WhatsApp accounts. Each object has:
  - **business_account_id** — WhatsApp Business account identifier.
  - **business_account_name** — Business account name.
  - **phone_number_id** — Phone number identifier.
  - **phone_number_name** — Phone number display name.
  - **phone_number** — Phone number.
  - **assigned_agent_id** — Identifier of the assigned Conversational AI agent.
  - **assigned_agent_name** — Name of the assigned agent.
