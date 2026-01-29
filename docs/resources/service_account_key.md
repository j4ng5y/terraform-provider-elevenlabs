# elevenlabs_service_account_key

Creates and manages an API key for a workspace service account in ElevenLabs. Use this to create keys with specific permissions and optional character limits for automation or integrations.

## Example Usage

```hcl
data "elevenlabs_workspace_service_accounts" "accounts" {}

# Create a key for the first service account
resource "elevenlabs_service_account_key" "automation" {
  user_id          = data.elevenlabs_workspace_service_accounts.accounts.service_accounts[0].user_id
  name             = "Automation Key"
  permissions      = ["content.read", "content.write"]
  character_limit  = 100000
}
```

## Argument Reference

- **user_id** (Required) — Service account user identifier (from `elevenlabs_workspace_service_accounts`).
- **name** (Required) — Display name for the key.
- **permissions** (Required) — List of permission strings (e.g. `content.read`, `content.write`).
- **character_limit** (Optional) — Optional character usage limit for the key.

## Attribute Reference

- **id** — The key identifier (set by the API).
- **user_id** — Service account user identifier.
- **name** — Name of the key.
- **api_key** — The generated API key (computed, sensitive). Store securely; it may not be shown again.
- **permissions** — Permissions granted to the key.
- **character_limit** — Character limit (if set).

## Import

Import by key identifier (from the ElevenLabs workspace or the `elevenlabs_workspace_service_accounts` data source). The API key value cannot be imported; only the resource identifier.

```bash
terraform import elevenlabs_service_account_key.automation <key_id>
```
