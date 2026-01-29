# elevenlabs_convai_phone_number

Imports and manages a phone number for Conversational AI in ElevenLabs. Use this to attach a Twilio (or other provider) number to your workspace for voice conversations.

## Example Usage

```hcl
resource "elevenlabs_convai_phone_number" "main" {
  phone_number       = "+15551234567"
  telephony_provider = "twilio"
  label              = "Support line"
}
```

## Argument Reference

- **phone_number** (Required) — The phone number in E.164 format (e.g. +15551234567).
- **telephony_provider** (Required) — Telephony provider (e.g. `twilio`).
- **label** (Optional) — Display label for the number.

## Attribute Reference

- **id** — The phone number resource identifier (set by the API).
- **phone_number** — The phone number.
- **telephony_provider** — The provider.
- **label** — The label.

## Import

Import by phone number identifier (from the ElevenLabs Conversational AI dashboard or the `elevenlabs_convai_phone_numbers` data source).

```bash
terraform import elevenlabs_convai_phone_number.main <phone_number_id>
```
