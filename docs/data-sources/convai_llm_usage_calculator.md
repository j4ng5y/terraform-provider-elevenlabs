# elevenlabs_convai_llm_usage_calculator

Calculates expected LLM usage and costs for an ElevenLabs Conversational AI agent. Use this to estimate token usage and pricing based on prompt length, knowledge base size, and retrieval-augmented generation settings.

## Example Usage

```hcl
data "elevenlabs_convai_llm_usage_calculator" "estimate" {
  agent_id        = "agent_abc123"
  prompt_length   = 500
  number_of_pages = 10
  rag_enabled     = true
}

output "llm_prices" {
  value = data.elevenlabs_convai_llm_usage_calculator.estimate.llm_prices
}
```

## Argument Reference

- **agent_id** (Required) — Identifier of the Conversational AI agent to calculate usage for.
- **prompt_length** (Optional) — Length of the prompt in characters.
- **number_of_pages** (Optional) — Number of pages (e.g. from PDF or URL content) in the agent knowledge base.
- **rag_enabled** (Optional) — Whether retrieval-augmented generation is enabled for the agent.

## Attribute Reference

- **llm_prices** — List of per-model usage and cost estimates. Each object has:
  - **model_name** — Name of the LLM model.
  - **input_cost_per_million_tokens** — Cost per million input tokens.
  - **output_cost_per_million_tokens** — Cost per million output tokens.
  - **estimated_input_tokens** — Estimated input token count.
  - **estimated_output_tokens** — Estimated output token count.
  - **estimated_cost** — Estimated total cost for the configuration.
