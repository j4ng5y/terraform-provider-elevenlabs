# elevenlabs_convai_settings

Represents workspace-wide Conversational AI settings in ElevenLabs. This resource is used to read or manage global ConvAI configuration for the workspace. It has no configurable arguments; the identifier is fixed.

## Example Usage

```hcl
resource "elevenlabs_convai_settings" "workspace" {}
```

## Argument Reference

There are no configurable arguments for this resource.

## Attribute Reference

- **id** — Fixed identifier for workspace settings (e.g. `workspace_settings`).

## Import

This resource does not support import in the usual way; it represents the workspace’s single settings object.
