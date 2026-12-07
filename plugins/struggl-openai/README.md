# STRUGGL Hybrid Coach — ChatGPT & Codex Plugin

Portable [Agent Plugins 1.0.0](https://agent-plugins.org/schemas/1.0.0/plugin.schema.json) package connecting **ChatGPT** and **OpenAI Codex** to STRUGGL's hosted Streamable HTTP MCP server (`https://struggl.singandclap.com/v1/connector/mcp`).

- **7 Zero-Auth Calculators (Read-Only):** `hyrox_pace`, `hyrox_splits`, `hyrox_autopsy`, `strength_benchmark`, `plates_zone2`, `volume_audit`, `interference_tax`
- **6 OAuth 2.1 Personal Ledger Tools:** `get_coaching_brief`, `get_profile`, `get_sessions`, `get_muscle_volume` (`read` scope); `log_workout`, `plan_workout` (`write` scope)
- **Install in Codex CLI / ChatGPT Desktop:**
  ```bash
  codex plugin marketplace add Kubyer/struggl-mcp
  ```
- **Docs & Account:** https://struggl.singandclap.com/connect · [API Docs](https://struggl.singandclap.com/v1/connector/docs)
- **Legal:** [Privacy Policy](https://struggl.singandclap.com/privacy) · [Terms of Service](https://struggl.singandclap.com/terms)
