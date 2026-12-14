# Installing STRUGGL MCP Across AI Clients

STRUGGL exposes two Streamable HTTP MCP endpoints:

- **OAuth 2.1 Full Connector (7 public calculators + 7 personal ledger tools + interactive MCP Apps UI cards):**
  `https://struggl.singandclap.com/v1/connector/mcp`
- **Zero-Auth Public Endpoint (7 sports-science calculators, or headless `Bearer stg_ath_...` token auth):**
  `https://struggl.singandclap.com/mcp`

Manage your account, start a free trial, or mint/revoke scoped personal tokens at **[https://struggl.singandclap.com/connect](https://struggl.singandclap.com/connect)**.

---

## 1. Claude Code & Claude Web / Desktop

**OAuth 2.1 Browser Sign-In (Recommended):**
```bash
claude mcp add --transport http struggl https://struggl.singandclap.com/v1/connector/mcp
```
*(In Claude Code run `/mcp` → `struggl` → **Authenticate**. On Claude.ai / Claude Desktop, add `https://struggl.singandclap.com/v1/connector/mcp` under **Connectors** or install from the Claude Plugin Directory.)*

**Zero-Auth Calculators Only:**
```bash
claude mcp add --transport http struggl https://struggl.singandclap.com/mcp
```

**Claude Code Plugin Bundle (MCP + Skills + Subagents):**
```text
/plugin marketplace add Kubyer/struggl-mcp
/plugin install struggl@struggl-marketplace
```

---

## 2. OpenAI ChatGPT & Codex

- **ChatGPT Web / Desktop Connectors:** Connect `https://struggl.singandclap.com/v1/connector/mcp` via OAuth 2.1.
- **Codex Plugin Marketplace:**
  ```bash
  codex plugin marketplace add Kubyer/struggl-mcp
  ```
- **Manual `~/.codex/config.toml` (Zero-Auth):**
  ```toml
  [mcp_servers.struggl]
  url = "https://struggl.singandclap.com/mcp"
  ```

---

## 3. Google Antigravity & Gemini CLI

- **Antigravity CLI / App:**
  ```bash
  agy plugin install https://github.com/Kubyer/struggl-mcp
  ```
  Or add to `~/.gemini/antigravity/mcp_config.json`:
  ```json
  {
    "mcpServers": {
      "struggl": {
        "serverUrl": "https://struggl.singandclap.com/v1/connector/mcp"
      }
    }
  }
  ```
- **Gemini CLI:**
  ```bash
  gemini extensions install https://github.com/Kubyer/struggl-mcp
  ```

---

## 4. Cursor, Windsurf & Grok Bot

Add to `.cursor/mcp.json` (or install from the Cursor / Grok Plugin Marketplace):
```json
{
  "mcpServers": {
    "struggl": {
      "url": "https://struggl.singandclap.com/v1/connector/mcp"
    }
  }
}
```

---

## 5. Meta Muse, Mistral Studio / Le Chat & Lovable

- **Meta Muse (Conversational Custom Connector):** Ask Muse directly in chat:
  > *"Create a custom MCP connector named STRUGGL pointing to `https://struggl.singandclap.com/v1/connector/mcp` with OAuth 2.1."*
  Muse initiates the OAuth 2.1 + PKCE sign-in link automatically (zero manual client ID/secret setup). Muse Code CLI also supports `https://struggl.singandclap.com/v1/connector/mcp` directly.
- **Mistral Le Chat / Studio & Lovable:** Add a custom remote MCP connector pointing to:
  - **With OAuth 2.1 Account Sync:** `https://struggl.singandclap.com/v1/connector/mcp`
  - **Zero-Auth Calculators Only:** `https://struggl.singandclap.com/mcp`

---

## 6. Nous Hermes Agent & Portable `SKILL.md`

- **Hermes Agent (`config.yaml`):**
  Add `struggl` under `mcp_servers` with `url: https://struggl.singandclap.com/v1/connector/mcp`, `auth: oauth`, and `trust: untrusted`, then run `hermes mcp login struggl`.
- **Universal Agent Skills (`skills.sh` — Cursor, Antigravity, Claude Code, Codex, Copilot):**
  ```bash
  npx skills add Kubyer/struggl-mcp
  ```

---

## 7. Local `stdio` Bridges (`npx` / `uvx` / Python)

For legacy MCP hosts that only support local `stdio` subprocesses:

```bash
# Node.js >= 18 (zero-dependency stdio -> HTTP bridge)
npx -y struggl-mcp

# Python >= 3.10 (also installs `import struggl_primitives`)
uvx struggl-mcp
```

Pass `STRUGGL_API_TOKEN=stg_ath_...` in the process environment if you want personal ledger access over `stdio`.
