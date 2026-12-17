<p align="center">
  <img src="assets/logo.svg" width="80" height="80" alt="STRUGGL Logo" />
</p>

<h1 align="center">STRUGGL MCP — Sports Science &amp; Hybrid Training Ledger</h1>

<p align="center">
  Zero-LLM-Math fitness coaching and workout tracking MCP server: deterministic strength, running, Hyrox &amp; ATHX calculators — plus OAuth 2.1 sync with your personal STRUGGL training log.<br/>
  Works across Claude, ChatGPT, Google Antigravity, Codex, Cursor, Grok, Meta Muse, and Hermes Agent.
</p>

<p align="center">
  <a href="https://struggl.singandclap.com/connect">Connect Account</a> ·
  <a href="https://struggl.singandclap.com/docs">MCP Docs</a> ·
  <a href="https://struggl.singandclap.com/compare/best-fitness-mcp-servers">Fitness MCP Comparison</a> ·
  <a href="docs/WHY_IT_WORKS.md">Why It Works</a> ·
  <a href="docs/INSTALL.md">Install Guide</a> ·
  <a href="benchmarks/llm_fitness_math_traps.md">5 LLM Math Traps</a>
</p>

<p align="center">
  <a href="https://www.claudeai.directory/launches/struggl"><img src="https://www.claudeai.directory/badge/struggl?theme=dark" alt="Listed on Claude AI Directory" height="36" /></a>
  &nbsp;
  <a href="https://glama.ai/mcp/connectors/io.github.Kubyer/struggl"><img src="https://glama.ai/mcp/connectors/io.github.Kubyer/struggl/badges/score.svg" alt="Glama MCP Connector Score" height="36" /></a>
  &nbsp;
  <a href="https://glama.ai/mcp/servers/Kubyer/struggl-mcp"><img src="https://glama.ai/mcp/servers/Kubyer/struggl-mcp/badges/score.svg" alt="Glama MCP Score" height="36" /></a>
  &nbsp;
  <a href="https://mcpservers.org/servers/kubyer/struggl-mcp"><img src="https://mcpservers.org/badge.svg" alt="Listed on mcpservers.org" height="24" /></a>
</p>

---

## Why It Works

- **LLMs coach; deterministic tools calculate:** Language models are great at planning and habit coaching, and unreliable at multi-step physiology arithmetic (forgetting athlete bodyweight on weighted pull-ups, defaulting to `220 - Age` heart-rate zones, or missing compound synergist fatigue).
- **Peer-reviewed sports science (1,104 mapped studies):** Every calculator runs published exercise-physiology equations (Wathan 1RM, Zourdos RPE/RIR, Tanaka + Karvonen Heart Rate Reserve, Schoenfeld/Pelland fractional 1.0x/0.5x hypertrophy landmarks, Williams EWMA ACWR, Robineau 6h interference spacing, and 200,000-finisher Hyrox compromised-running curves) instead of free-text estimation.
- **Stateful workout tracking & coaching ledger:** All 7 calculators work immediately with **zero login and zero cost**. Connecting a STRUGGL account via OAuth 2.1 (14-day free trial, no card required; Coach plan €20/month or €204/year) adds longitudinal training history, 17-muscle weekly volume tracking, progression forecasting, and two-way workout logging/scheduling across Web, iOS, and Android.
- **Honest scope:** Focused on deterministic strength, weighted calisthenics, running, Hyrox, and ATHX programming — not camera/video swing or shot biomechanics.

Read more in **[`docs/WHY_IT_WORKS.md`](docs/WHY_IT_WORKS.md)** and **[`benchmarks/llm_fitness_math_traps.md`](benchmarks/llm_fitness_math_traps.md)**.

---

## Quick Start

### Option A — Full OAuth 2.1 Connector (7 Calculators + 7 Personal Ledger Tools)
Paste `https://struggl.singandclap.com/v1/connector/mcp` into **Claude**, **ChatGPT**, **Meta Muse**, or **Mistral** Connectors, or run:
```bash
claude mcp add --transport http struggl https://struggl.singandclap.com/v1/connector/mcp
```

### Option B — Zero-Auth Calculators Only (No Account Required)
Connect `https://struggl.singandclap.com/mcp` directly over Streamable HTTP, or bridge locally via `stdio`:
```bash
npx -y struggl-mcp
# or Python: uvx struggl-mcp
```

Full setup snippets for **Google Antigravity, OpenAI Codex, Cursor, Grok, Hermes Agent, Gemini CLI, Lovable, and `SKILL.md`**: **[`docs/INSTALL.md`](docs/INSTALL.md)**.

---

## Included Tools (14)

### 7 Free Sports-Science Calculators (Read-Only, No Login)

| Tool | What It Answers |
|---|---|
| `hyrox_pace` | Compromised Hyrox `1 km` run pace band, projected finish time, and Riegel 10K / Half / Marathon equivalents from a 5K time |
| `hyrox_splits` | Lap-by-lap `8 × 1 km` compromised Hyrox pacing plan by division (Open, Pro, Doubles) and early-overpacing cost |
| `hyrox_autopsy` | Post-race or simulation diagnostic comparing your actual run and station splits against benchmark pacing |
| `strength_benchmark` | Estimated 1RM (Wathan), bodyweight/sex/age-adjusted strength score (`0–100`), tier, and kg to the next tier |
| `plates_zone2` | Working weight for target `reps @ RPE` (including bodyweight on pull-ups/dips), barbell plate pairs, and Karvonen Zone 2 HR |
| `volume_audit` | Weekly 17-muscle hypertrophy audit (direct + synergist hard sets vs. MEV / MAV / MRV landmarks and junk volume) |
| `interference_tax` | Weekly hybrid schedule check for strength-endurance recovery conflicts and intensity distribution |

### 7 Personal Training Ledger Tools (OAuth 2.1 or Personal Token)

| Tool | Scope | What It Does |
|---|---|---|
| `get_coaching_brief` | `read` | Unified readiness snapshot: profile, race goals, workload trends, weekly 17-muscle volume, and recent sessions |
| `get_profile` | `read` | Athlete biometrics, current training phase, target race dates, and active movement constraints |
| `get_sessions` | `read` | Completed and planned workouts across a rolling `1–90` day window or a single calendar date |
| `get_muscle_volume` | `read` | Current-week effective hard sets across all 17 muscle groups from your saved training log |
| `forecast_progression` | `read` | Multi-scenario historical + projected strength curves and month-over-month missed-workout impact |
| `log_workout` | `write` | Append one or a batch of completed strength, endurance, or mobility exercises to your training log |
| `plan_workout` | `write` | Schedule or update upcoming workouts on your STRUGGL training calendar |

---

## Documentation

- **[Why It Works (`docs/WHY_IT_WORKS.md`)](docs/WHY_IT_WORKS.md)** — Architectural breakdown of deterministic physiology vs. longitudinal training state.
- **[Client Install Guide (`docs/INSTALL.md`)](docs/INSTALL.md)** — Copy-paste setup for every supported AI assistant, IDE, and CLI.
- **[5 LLM Exercise Math Traps (`benchmarks/llm_fitness_math_traps.md`)](benchmarks/llm_fitness_math_traps.md)** — Reproducible JSON-RPC test cases and peer-reviewed citations.
- **[Open-Core Python Primitives (`struggl_primitives.py`)](struggl_primitives.py)** & **[Builder Skill (`skills/fitness-agent-primitives/SKILL.md`)](skills/fitness-agent-primitives/SKILL.md)** — Reference single-session formulas for developers building fitness tools.

## Privacy, Security &amp; License

- **Zero Secrets in Repository:** Declarative manifests, `SKILL.md` workflows, reference primitives, and a thin HTTP-to-stdio bridge (`python scripts/verify_public_bundle.py`).
- **Scoped, Revocable Access:** OAuth 2.1 + PKCE (`read` and `write` scopes, with read-only connection supported) and SHA-256-hashed personal tokens revocable anytime at [struggl.singandclap.com/connect](https://struggl.singandclap.com/connect). Raw Apple HealthKit and Android Health Connect sensor records remain isolated and are never exposed through MCP.
- **Legal, Store Apps &amp; Support:** [iOS App Store](https://apps.apple.com/app/struggl/id6811683541) · [Google Play](https://play.google.com/store/apps/details?id=com.singandclap.struggl) · [Privacy Policy](https://struggl.singandclap.com/privacy) · [Terms of Service](https://struggl.singandclap.com/terms) · [Connector Docs](https://struggl.singandclap.com/v1/connector/docs) · `taha@tbaziz.com`
- **License:** Apache License 2.0 ([`LICENSE`](LICENSE), [`NOTICE`](NOTICE)) — covers all manifests, skills, documentation, reference primitives, and client code in this repository. Hosted services at `struggl.singandclap.com` are operated by Sing And Clap SASU.
