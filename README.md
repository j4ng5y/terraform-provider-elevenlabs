# Terraform Provider for ElevenLabs

[![CI](https://github.com/j4ng5y/terraform-provider-elevenlabs/actions/workflows/ci.yml/badge.svg)](https://github.com/j4ng5y/terraform-provider-elevenlabs/actions/workflows/ci.yml)
[![Go Report Card](https://goreportcard.com/badge/github.com/j4ng5y/terraform-provider-elevenlabs)](https://goreportcard.com/report/github.com/j4ng5y/terraform-provider-elevenlabs)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

Manage [ElevenLabs](https://elevenlabs.io) voices, Conversational AI agents, Studio projects, and workspace resources as infrastructure. Compatible with **Terraform** and **OpenTofu**.

---

## Quick Start

### 1. Add the provider

**Terraform (HashiCorp Registry):**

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

**OpenTofu (OpenTofu Registry):**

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

### 2. Set your API key

Get an API key from [ElevenLabs → Profile → API Key](https://elevenlabs.io/app/settings/api-keys).

**Option A — Environment variable (recommended):**

```bash
export ELEVENLABS_API_KEY="your-api-key"
```

**Option B — Provider block (avoid for committed configs):**

```hcl
provider "elevenlabs" {
  api_key = "your-api-key"
}
```

### 3. Run Terraform

```bash
terraform init
terraform plan
terraform apply
```

---

## What You Can Do

| Area | Resources & data sources |
|------|---------------------------|
| **Voices** | Clone voices from audio, manage [Professional Voice Cloning](https://elevenlabs.io/voice-cloning), voice samples |
| **Studio** | Long-form [Studio projects](https://elevenlabs.io/studio), default model and voice |
| **Conversational AI** | [Conversational AI](https://elevenlabs.io/conversational-ai) agents, tools, knowledge bases, Model Context Protocol servers, phone numbers, WhatsApp |
| **Workspace** | Members, groups, invites, webhooks, service accounts, shared voices |
| **Content** | Pronunciation dictionaries, Audio Native player settings |

Full list: [Provider documentation (Terraform Registry)](https://registry.terraform.io/providers/j4ng5y/elevenlabs/latest/docs) · [OpenTofu Registry](https://registry.opentofu.org/providers/j4ng5y/elevenlabs/latest/docs)

---

## Example: Voice + Studio project

```hcl
terraform {
  required_providers {
    elevenlabs = { source = "j4ng5y/elevenlabs", version = "~> 0.2" }
  }
}

provider "elevenlabs" {}

# Available text-to-speech models
data "elevenlabs_models" "all" {}

locals {
  multilingual_v2 = [for m in data.elevenlabs_models.all.models : m.model_id if m.model_id == "eleven_multilingual_v2"][0]
}

# Cloned voice from your audio
resource "elevenlabs_voice" "narrator" {
  name        = "Narrator"
  description = "Voice for long-form content."
  files       = ["./samples/reference.mp3"]
}

# Studio project using that voice
resource "elevenlabs_project" "podcast" {
  name                      = "Weekly Podcast"
  default_model_id          = local.multilingual_v2
  default_paragraph_voice_id = elevenlabs_voice.narrator.id
}
```

---

## Example: Conversational AI agent

```hcl
resource "elevenlabs_convai_agent" "support" {
  name   = "Support Bot"
  prompt = "You are a helpful support agent. Be concise and friendly."
  first_message = "Hi, how can I help you today?"
  language      = "en"
}
```

---

## Documentation

- **Terraform Registry:** [j4ng5y/elevenlabs docs](https://registry.terraform.io/providers/j4ng5y/elevenlabs/latest/docs)
- **OpenTofu Registry:** [j4ng5y/elevenlabs docs](https://registry.opentofu.org/providers/j4ng5y/elevenlabs/latest/docs)
- **In this repo:** [docs/index.md](./docs/index.md) — full resource and data source list

---

## Requirements

- **Terraform** >= 1.0 or **OpenTofu** >= 1.0
- **ElevenLabs API key** — [create one](https://elevenlabs.io/app/settings/api-keys) in your account

---

## Development

- **Build:** `go build -o terraform-provider-elevenlabs`
- **Unit tests:** `go test ./...`
- **Acceptance tests:** `TF_ACC=1 ELEVENLABS_API_KEY="..." go test -v ./internal/provider/`
- **Local override:** Use [development overrides](https://developer.hashicorp.com/terraform/cli/config/config-file#development-overrides-for-provider-developers) in `~/.terraformrc` to point at your build.

See [docs/index.md](./docs/index.md) for the full resource list and [examples/](./examples/) for more HCL.

---

## Contributing

Contributions are welcome. For large changes, open an issue first.

## License

MIT — see [LICENSE](LICENSE).
