# elevenlabs_workspace_service_accounts

Lists workspace service accounts in your ElevenLabs workspace. Use this to reference service account identifiers when creating keys or assigning permissions.

## Example Usage

```hcl
data "elevenlabs_workspace_service_accounts" "accounts" {}

output "service_account_names" {
  value = [for a in data.elevenlabs_workspace_service_accounts.accounts.service_accounts : a.name]
}
```

## Argument Reference

No configurable arguments.

## Attribute Reference

- **service_accounts** — List of workspace service accounts. Each object has:
  - **service_account_user_id** — Service account user identifier.
  - **name** — Display name of the service account.
