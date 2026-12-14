# STRUGGL Hybrid Coach — Hermes Agent Plugin

**Disclosure:** STRUGGL (`https://struggl.singandclap.com`) is operated by **Sing And Clap SASU**, the submitter and maintainer of this plugin.

This Hermes Agent plugin connects Hermes to STRUGGL's remote Streamable HTTP MCP server (`https://struggl.singandclap.com/v1/connector/mcp`) using Hermes' native OAuth 2.1 + PKCE flow, marked `trust: untrusted` so write actions (`log_workout`, `plan_workout`) always ask for user confirmation before modifying your training ledger.

## Included Tools (14)

### 7 Deterministic Sports-Science Calculators (Read-Only)
- `hyrox_pace` — Compromised Hyrox `1 km` pace band, finish estimate, and Riegel 10K/Half/Marathon projections from a 5K time.
- `hyrox_splits` — Lap-by-lap `8 × 1 km` compromised Hyrox splits by division (Open, Pro, Doubles) and Lap 1 overpacing cost.
- `hyrox_autopsy` — Post-race or simulation split and station bottleneck diagnostic.
- `strength_benchmark` — Piecewise Wathan e1RM, bodyweight/sex/age-adjusted strength score (`0–100`), tier, and kg to next tier.
- `plates_zone2` — Target `reps @ RPE` working weight (including bodyweight on weighted pull-ups/dips), barbell plates per side, and Karvonen Zone 2 HR.
- `volume_audit` — Weekly 17-muscle hypertrophy audit (`1.0x` primary / `0.5x` synergist hard sets vs. MEV/MAV/MRV landmarks).
- `interference_tax` — Weekly strength + endurance schedule check for AMPK-mTOR proximity, glycogen, and heavy-hinge conflicts.

### 7 Personal Training Ledger Tools (OAuth 2.1 + PKCE)
- `get_coaching_brief` (`read`) — Unified athlete readiness dossier (biometrics, goals, pain constraints, EWMA ACWR, 17-muscle volume, e1RM progress, memories, recent sessions).
- `get_profile` (`read`) — Athlete biometric profile, race goals, and active pain constraints.
- `get_sessions` (`read`) — Completed and planned training sessions over `1–90` days or a single `YYYY-MM-DD` date.
- `get_muscle_volume` (`read`) — Current-week 17-muscle effective hard-set summary from your saved ledger.
- `forecast_progression` (`read`) — Multi-scenario historical + projected strength curves and month-over-month missed-workout impact.
- `log_workout` (`write`, asks before writing) — Record completed strength, endurance, or mobility sessions.
- `plan_workout` (`write`, asks before writing) — Schedule or update planned calendar sessions.

## Privacy & Support

- **Auth & Revocation:** Scoped OAuth 2.1 + PKCE (`read` or `read + write`) revocable anytime at [https://struggl.singandclap.com/connect](https://struggl.singandclap.com/connect). Raw Apple HealthKit and Android Health Connect records are never exposed over MCP.
- **Links:** [Privacy Policy](https://struggl.singandclap.com/privacy) · [Terms of Service](https://struggl.singandclap.com/terms) · [Connector Docs](https://struggl.singandclap.com/v1/connector/docs) · `taha@tbaziz.com`
- **License:** Apache-2.0 (`LICENSE`, `NOTICE`).
