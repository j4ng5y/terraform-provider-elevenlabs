# elevenlabs Provider

This page is the provider documentation shown on the [Terraform Registry](https://registry.terraform.io/providers/j4ng5y/elevenlabs/latest/docs) and [OpenTofu Registry](https://registry.opentofu.org/providers/j4ng5y/elevenlabs/latest/docs). For the repository overview and development guide, see the [README on GitHub](https://github.com/j4ng5y/terraform-provider-elevenlabs).

---

Manage [ElevenLabs](https://elevenlabs.io) voices, [Conversational AI](https://elevenlabs.io/conversational-ai) agents, Studio projects, and workspace resources as infrastructure. Use this provider with **Terraform** or **OpenTofu** to version and automate your ElevenLabs setup.

Use cases:

- **Voices** — Clone voices from audio files, use [Professional Voice Cloning](https://elevenlabs.io/voice-cloning), manage voice samples
- **Studio** — Create and manage [long-form Studio projects](https://elevenlabs.io/studio) with default models and voices
- **Conversational AI** — Configure agents, tools, knowledge bases, Model Context Protocol servers, phone numbers, and WhatsApp
- **Workspace** — Manage members, groups, invites, webhooks, service accounts, and shared voices

---

## Installation

### Terraform (HashiCorp Registry)

```hcl
terraform {
  required_providers {
    elevenlabs = {
      source  = "j4ng5y/elevenlabs"
      version = "~> 0.2"
    }
  }
}

provider "elevenlabs" {}
```

### OpenTofu (OpenTofu Registry)

```hcl
terraform {
  required_providers {
    elevenlabs = {
      source  = "opentofu.org/j4ng5y/elevenlabs"
      version = "~> 0.2"
    }
  }
}

provider "elevenlabs" {}
```

---

## Authentication

The provider uses an **ElevenLabs API key**. Create one at [ElevenLabs → Profile → API Key](https://elevenlabs.io/app/settings/api-keys).

**Recommended:** set the `ELEVENLABS_API_KEY` environment variable so the key is not stored in code:

```bash
export ELEVENLABS_API_KEY="your-api-key"
```

Alternatively, pass the key in the provider block:

```hcl
provider "elevenlabs" {
  api_key = "your-api-key"
}
```

---

## Example Usage

```hcl
# List available text-to-speech models
data "elevenlabs_models" "all" {}

# Clone a voice from your audio
resource "elevenlabs_voice" "narrator" {
  name        = "Narrator"
  description = "Voice for long-form content."
  files       = ["./samples/reference.mp3"]
}

# Create a Studio project
resource "elevenlabs_project" "podcast" {
  name                      = "Weekly Podcast"
  default_model_id          = "eleven_multilingual_v2"
  default_paragraph_voice_id = elevenlabs_voice.narrator.id
}
```

---

## Argument Reference

- **api_key** (Optional) — ElevenLabs API key. Prefer the `ELEVENLABS_API_KEY` environment variable instead of setting this in the provider block.

---

## Resources and Data Sources

### Voices

| Type | Name | Description |
|------|------|-------------|
| Resource | [voice](resources/voice.md) | Custom cloned voice from audio files |
| Resource | [voice_sample](resources/voice_sample.md) | Add or update samples for an existing voice |
| Resource | [pvc_voice](resources/pvc_voice.md) | Professional Voice Cloning voice |
| Resource | [pvc_voice_sample](resources/pvc_voice_sample.md) | Training sample for a Professional Voice Cloning voice |
| Resource | [shared_voice](resources/shared_voice.md) | Share a voice with another workspace |
| Data Source | [voices](data-sources/voices.md) | List voices |
| Data Source | [pvc_voices](data-sources/pvc_voices.md) | List Professional Voice Cloning voices |
| Data Source | [pvc_voice_samples](data-sources/pvc_voice_samples.md) | List samples for a Professional Voice Cloning voice |

### Models and content

| Type | Name | Description |
|------|------|-------------|
| Data Source | [models](data-sources/models.md) | Available text-to-speech models and capabilities |
| Resource | [project](resources/project.md) | Studio long-form project |
| Data Source | [projects](data-sources/projects.md) | List Studio projects |
| Resource | [pronunciation_dictionary](resources/pronunciation_dictionary.md) | Pronunciation dictionary |
| Resource | [pronunciation_dictionary_rules](resources/pronunciation_dictionary_rules.md) | Rules for a pronunciation dictionary |
| Resource | [pronunciation_dictionary_update](resources/pronunciation_dictionary_update.md) | Update dictionary from file |
| Data Source | [pronunciation_dictionaries](data-sources/pronunciation_dictionaries.md) | List pronunciation dictionaries |
| Data Source | [pronunciation_dictionary_download](data-sources/pronunciation_dictionary_download.md) | Download dictionary file |
| Resource | [audio_native](resources/audio_native.md) | Audio Native player settings |
| Resource | [audio_native_content_update](resources/audio_native_content_update.md) | Update Audio Native content |

### Conversational AI

| Type | Name | Description |
|------|------|-------------|
| Resource | [convai_agent](resources/convai_agent.md) | Conversational AI agent |
| Resource | [convai_agent_duplicate](resources/convai_agent_duplicate.md) | Duplicate an agent |
| Resource | [convai_agent_test](resources/convai_agent_test.md) | Agent test configuration |
| Resource | [convai_agent_test_runner](resources/convai_agent_test_runner.md) | Run agent tests |
| Resource | [convai_conversation](resources/convai_conversation.md) | Conversation resource |
| Resource | [convai_conversation_simulation](resources/convai_conversation_simulation.md) | Simulate a conversation |
| Resource | [convai_knowledge_base](resources/convai_knowledge_base.md) | Knowledge base |
| Resource | [convai_knowledge_base_rag_index](resources/convai_knowledge_base_rag_index.md) | Retrieval-augmented generation index for a knowledge base |
| Resource | [convai_mcp_server](resources/convai_mcp_server.md) | Model Context Protocol server configuration |
| Resource | [convai_mcp_tool_config](resources/convai_mcp_tool_config.md) | Model Context Protocol tool configuration |
| Resource | [convai_mcp_tool_approval](resources/convai_mcp_tool_approval.md) | Model Context Protocol tool approval |
| Resource | [convai_tool](resources/convai_tool.md) | Agent tool |
| Resource | [convai_secret](resources/convai_secret.md) | Secret for agents |
| Resource | [convai_settings](resources/convai_settings.md) | Conversational AI settings |
| Resource | [convai_phone_number](resources/convai_phone_number.md) | Phone number for Conversational AI |
| Resource | [convai_whatsapp_account](resources/convai_whatsapp_account.md) | WhatsApp account |
| Data Source | [convai_agents](data-sources/convai_agents.md) | List Conversational AI agents |
| Data Source | [convai_agents_filtered](data-sources/convai_agents_filtered.md) | List agents with filters |
| Data Source | [convai_knowledge_bases](data-sources/convai_knowledge_bases.md) | List knowledge bases |
| Data Source | [convai_mcp_servers](data-sources/convai_mcp_servers.md) | List Model Context Protocol servers |
| Data Source | [convai_tools](data-sources/convai_tools.md) | List tools |
| Data Source | [convai_secrets](data-sources/convai_secrets.md) | List secrets |
| Data Source | [convai_phone_numbers](data-sources/convai_phone_numbers.md) | List phone numbers |
| Data Source | [convai_whatsapp_accounts](data-sources/convai_whatsapp_accounts.md) | List WhatsApp accounts |
| Data Source | [convai_conversations](data-sources/convai_conversations.md) | List conversations |
| Data Source | [convai_signed_url](data-sources/convai_signed_url.md) | Get signed URL for agent |
| Data Source | [convai_dashboard_settings](data-sources/convai_dashboard_settings.md) | Dashboard settings |
| Data Source | [convai_batch_calling](data-sources/convai_batch_calling.md) | Batch calling |
| Data Source | [convai_llm_usage_calculator](data-sources/convai_llm_usage_calculator.md) | LLM usage calculator |

### Workspace

| Type | Name | Description |
|------|------|-------------|
| Resource | [workspace_member](resources/workspace_member.md) | Workspace member |
| Resource | [workspace_invite](resources/workspace_invite.md) | Invite to workspace |
| Resource | [workspace_group_membership](resources/workspace_group_membership.md) | Group membership |
| Resource | [workspace_group_member](resources/workspace_group_member.md) | Member of a group |
| Resource | [workspace_webhook](resources/workspace_webhook.md) | Workspace webhook |
| Resource | [service_account_key](resources/service_account_key.md) | Service account key |
| Resource | [resource_share](resources/resource_share.md) | Share a resource |
| Data Source | [workspace_members](data-sources/workspace_members.md) | List workspace members |
| Data Source | [workspace_invites](data-sources/workspace_invites.md) | List invites |
| Data Source | [workspace_groups](data-sources/workspace_groups.md) | List groups |
| Data Source | [workspace_webhooks](data-sources/workspace_webhooks.md) | List webhooks |
| Data Source | [workspace_service_accounts](data-sources/workspace_service_accounts.md) | List service accounts |
| Data Source | [workspace_resources](data-sources/workspace_resources.md) | List workspace resources |
