# elevenlabs_convai_whatsapp_account

Creates and manages a Conversational AI WhatsApp account in ElevenLabs. Use this to connect a WhatsApp Business number to an agent for voice or text conversations.

## Example Usage

```hcl
resource "elevenlabs_convai_agent" "support" {
  name   = "Support"
  prompt = "You are a helpful support agent."
}

resource "elevenlabs_convai_whatsapp_account" "business" {
  phone_number_id     = "phone_abc123"
  business_account_id = "business_xyz789"
  token_code          = "your-whatsapp-token"
  assigned_agent_id   = elevenlabs_convai_agent.support.id
}
```

## Argument Reference

- **phone_number_id** (Required) — Identifier of the phone number to associate with this WhatsApp account (from your WhatsApp Business API).
- **business_account_id** (Required) — Business account identifier from your WhatsApp Business API.
- **token_code** (Required) — Token code from the WhatsApp Business API setup flow (sensitive).
- **assigned_agent_id** (Optional) — Identifier of the Conversational AI agent to assign (from `elevenlabs_convai_agent` or `elevenlabs_convai_agents`).

## Attribute Reference

- **phone_number_id** — Phone number identifier.
- **business_account_id** — Business account identifier.
- **assigned_agent_id** — Assigned agent identifier.
- **business_account_name** — Name of the WhatsApp business account (computed).
- **phone_number_name** — Display name of the phone number (computed).
- **phone_number** — The phone number (computed).
- **assigned_agent_name** — Name of the assigned agent (computed).

## Import

Import by WhatsApp account identifier (from the ElevenLabs Conversational AI dashboard or the `elevenlabs_convai_whatsapp_accounts` data source).

```bash
terraform import elevenlabs_convai_whatsapp_account.business <whatsapp_account_id>
```
