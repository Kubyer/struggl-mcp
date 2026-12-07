# Why STRUGGL MCP Works

AI assistants are excellent training partners for **conversation** — adapting schedules around work travel, explaining concepts, and keeping athletes consistent. At the same time, raw language models predict tokens rather than executing physiology equations or maintaining a structured workout database.

STRUGGL MCP separates **conversational coaching** (handled by your AI agent) from **deterministic exercise science and longitudinal training state** (handled by STRUGGL).

---

## 1. Where Free-Text LLM Arithmetic Breaks Down

When an LLM estimates training numbers in prose without calling a tool, five recurring errors show up across strength, running, and hybrid racing:

1. **Weighted Calisthenics System Load:** On weighted pull-ups, chin-ups, and dips, intensity percentages apply to **total system mass** (`bodyweight + belt load`), then bodyweight is subtracted back out. Applying RPE percentages only to external belt weight systematically overshoots the prescribed load.
2. **Heart-Rate Zone Shortcuts (`220 - Age`):** Generic `%HRmax` defaults ignore resting heart rate. Well-conditioned hybrid athletes with low resting heart rates have a wider Heart Rate Reserve, so `220 - Age` routinely under-prescribes aerobic Zone 2 targets by 15–20 bpm.
3. **Hidden Compound Synergist Volume:** Counting only direct isolation sets ignores the heavy triceps, anterior deltoid, biceps, and posterior-chain workload accumulated during compound presses, rows, and hinges — while counting light warm-up sets inflates effective hypertrophy volume.
4. **Uniform Pacing in Compromised Running (Hyrox):** Treating `8 × 1 km` runs interleaved with sleds, burpees, rowing, and lunges like a flat open 10K encourages fast Lap 1 pacing that compounds peripheral fatigue in the second half of the race.
5. **Cross-Modal Recovery Blindness:** Evaluating lifting and running sessions in isolation misses close-proximity strength-endurance interference, glycogen depletion before heavy lower-body sessions, and axial hinge fatigue before speed work.

Reproducible JSON-RPC inputs and outputs for all five scenarios are documented in **[`../benchmarks/llm_fitness_math_traps.md`](../benchmarks/llm_fitness_math_traps.md)**.

---

## 2. Published Sports-Science Foundations

STRUGGL's public calculators ground prescriptions in established peer-reviewed literature rather than ad-hoc heuristics:

- **1RM & RPE Load Prescription (`strength_benchmark`, `plates_zone2`):** Wathan (1994) / LeSuer et al. (1997) 1RM estimation paired with Zourdos et al. (2016) Reps-in-Reserve (RIR) RPE scaling and Olympic barbell plate rounding.
- **Aerobic Heart-Rate Zones (`plates_zone2`):** Tanaka, Monahan & Seals (2001) maximum heart-rate estimation combined with Karvonen, Kentala & Mustala (1957) Heart Rate Reserve (`HRR`) zones.
- **Endurance & Compromised Pacing (`hyrox_pace`, `hyrox_splits`, `hyrox_autopsy`):** Riegel (1981) distance-time scaling and station-compromised running analysis (`Frontiers in Physiology`, 2025, `DOI: 10.3389/fphys.2025.1519240`), calibrated on STRUGGL's hosted race-pacing engine.
- **Weekly Hypertrophy Landmarks (`volume_audit`, `get_muscle_volume`):** Schoenfeld, Ogborn & Krieger (2017) dose-response relationships, Pelland et al. (2024) primary-versus-synergist fractional set weighting, and Robinson et al. (2024) proximity-to-failure gating across 17 muscle groups (`MEV`, `MAV`, `MRV`).
- **Concurrent Hybrid Scheduling (`interference_tax`):** Concurrent strength-and-endurance recovery principles from Wilson et al. (2012), Robineau et al. (2016), Schumann et al. (2022), and Seiler (2010) polarized intensity distribution.

---

## 3. Stateless Calculators vs. Longitudinal Training State

STRUGGL MCP exposes two complementary layers over Streamable HTTP:

| Layer | Endpoint | When It Is Enough |
|---|---|---|
| **Stateless Calculators** (7 tools, no auth) | `https://struggl.singandclap.com/mcp` | Answering self-contained questions from numbers provided in chat (e.g., *"What are my Hyrox splits from a 21:30 5K?"* or *"What plates do I load for 8 reps @ RPE 8?"*). |
| **Stateful Athlete Ledger** (13 tools, OAuth 2.1) | `https://struggl.singandclap.com/v1/connector/mcp` | Multi-week coaching that depends on what the athlete actually lifted and ran over the past weeks, current weekly 17-muscle volume, upcoming race dates, and persistent workout logging/scheduling. |

By hosting the stateful workload engine behind OAuth 2.1 (`get_coaching_brief`, `get_profile`, `get_sessions`, `get_muscle_volume`, `log_workout`, `plan_workout`), any MCP-compatible assistant gains consistent longitudinal memory that stays synchronized with the STRUGGL web and mobile app.

---

## 4. Safety, Scope & Privacy Boundaries

- **Athletic Analytics Only (18+):** STRUGGL provides deterministic sports-science calculations and workout tracking for healthy adults. It does not provide medical diagnosis, clinical treatment, or rehabilitation advice.
- **Explicit Read / Write Separation:** All 7 public calculators and 4 ledger inspection tools are strictly read-only (`readOnlyHint: true`). Users can limit OAuth 2.1 connections to `read` scope, and write tools (`log_workout`, `plan_workout`) run only on explicit athlete request.
- **On-Device Wearable Isolation:** Raw Apple HealthKit and Android Health Connect sensor records remain isolated within the native app boundary and are never exported through external MCP connectors.
