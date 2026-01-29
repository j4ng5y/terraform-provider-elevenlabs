# elevenlabs_projects

Returns the list of Studio projects in your ElevenLabs account. Use this to reference project identifiers or to inspect existing projects.

## Example Usage

```hcl
# List all Studio projects
data "elevenlabs_projects" "all" {}

# Reference a project by identifier (e.g. for outputs or other resources)
output "project_ids" {
  value = [for p in data.elevenlabs_projects.all.projects : p.project_id]
}

# Find a project by name
locals {
  podcast_id = [for p in data.elevenlabs_projects.all.projects : p.project_id if p.name == "Weekly Podcast"][0]
}
```

## Argument Reference

There are no arguments for this data source.

## Attribute Reference

- **projects** — List of project objects, each with:
  - **project_id** — Unique project identifier.
  - **name** — Project name.
  - **default_model_id** — Default text-to-speech model identifier.
  - **default_paragraph_voice_id** — Default paragraph voice identifier.
  - **default_title_voice_id** — Default title voice identifier.
  - **state** — Project state.
