# STRUGGL — Sports Science & Hybrid Training Coach

**Deterministic strength, running, and Hyrox calculators plus OAuth 2.1 workout ledger sync for Claude Code, Cowork, and Claude apps.**

Language models excel at coaching dialogue and schedule adaptation, while free-text physiology math frequently drifts (omitting athlete bodyweight on weighted pull-ups, using `220 - Age` instead of Heart Rate Reserve, or missing compound synergist set fatigue). **STRUGGL** pairs 14 deterministic MCP tools at `https://struggl.singandclap.com/v1/connector/mcp` with coaching skills and review subagents.

---

## Included Components

### 1. Remote MCP Connector (`https://struggl.singandclap.com/v1/connector/mcp`)
Connects over HTTPS with **OAuth 2.1 + PKCE** and renders interactive **MCP Apps UI cards** (`ui://struggl/coach-card.html`):

| Tool | Access | Purpose |
|---|---|---|
| `hyrox_pace` | Read-only | Compromised Hyrox `1 km` run pace band, finish estimate, and Riegel 10K / Half / Marathon projections |
| `hyrox_splits` | Read-only | Lap-by-lap `8 × 1 km` compromised Hyrox pacing plan by division and early-overpacing cost |
| `hyrox_autopsy` | Read-only | Post-race or simulation split and station bottleneck diagnosis |
| `strength_benchmark` | Read-only | Estimated 1RM (Wathan), relative strength score (`0–100`), tier, and kg to next tier |
| `plates_zone2` | Read-only | Target `reps @ RPE` working weight (with bodyweight on pull-ups/dips), barbell plates, and Karvonen Zone 2 HR |
| `volume_audit` | Read-only | Weekly 17-muscle hypertrophy audit (direct + synergist hard sets vs. MEV / MAV / MRV) |
| `interference_tax` | Read-only | Weekly strength + endurance schedule check for cross-modal recovery conflicts |
| `get_coaching_brief` | Read-only | Unified athlete readiness snapshot: biometrics, race goals, workload trends, 17-muscle volume, and recent sessions |
| `get_profile` | Read-only | Athlete biometrics, current training phase, target race dates, and active movement constraints |
| `get_sessions` | Read-only | Completed and planned workouts over `1–90` days or a single `YYYY-MM-DD` date |
| `get_muscle_volume` | Read-only | Current-week effective hard sets across all 17 muscle groups from the athlete's saved log |
| `forecast_progression` | Read-only | Multi-scenario historical + projected strength curves and month-over-month missed-workout impact |
| `log_workout` | Write | Append completed strength, endurance, or mobility exercises to the athlete's training log |
| `plan_workout` | Write | Schedule or update upcoming workouts on the athlete's training calendar |

### 2. Skills (`skills/`) & Agents (`agents/`)
- **`struggl-coach` & `struggl-hybrid-coach`:** Workflow and subagent for readiness checks, race-split modeling, weekly hybrid programming, and confirmed workout logging.
- **`fitness-agent-primitives` & `fitness-math-auditor`:** Developer reference guide and code/prompt auditor for catching common exercise-physiology math bugs.

---

## Authentication, Privacy & Support

- **Declared Endpoint Only:** Tool calls connect exclusively to `https://struggl.singandclap.com/v1/connector/mcp` over HTTPS. No local credentials or unrelated files are read.
- **OAuth 2.1 + PKCE:** Browser sign-in supports `read` and `write` scopes (including read-only mode) and can be revoked anytime at [https://struggl.singandclap.com/connect](https://struggl.singandclap.com/connect).
- **Data Scope:** The 7 calculators process only the numerical inputs in the call. Ledger tools access your STRUGGL profile and workout log, and write entries only when explicitly requested. Raw Apple HealthKit and Android Health Connect sensor records are never exposed via MCP.
- **Links:** [Privacy Policy](https://struggl.singandclap.com/privacy) · [Terms of Service](https://struggl.singandclap.com/terms) · [Connector Docs](https://struggl.singandclap.com/v1/connector/docs) · [Support](https://struggl.singandclap.com/connect) (`taha@tbaziz.com`)

## License

Apache License 2.0 — see `LICENSE` and `NOTICE`. Published by **Sing And Clap SASU** ([https://struggl.singandclap.com](https://struggl.singandclap.com)).
