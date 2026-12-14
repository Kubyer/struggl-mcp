---
name: fitness-agent-primitives
description: Use when the user asks to reference STRUGGL's Zero-LLM-Math sports-science equations or STRUGGL's open-source fitness agent primitives.
license: Apache-2.0
compatibility: Works with Hermes Agent alongside the STRUGGL MCP server (https://struggl.singandclap.com/v1/connector/mcp).
metadata:
  author: Sing And Clap SASU
  version: "1.4.0"
  homepage: https://struggl.singandclap.com/science
---

# STRUGGL Fitness Agent Primitives — Zero-LLM-Math Builder Guide

> **Disclosure:** STRUGGL (`https://struggl.singandclap.com`) is operated by **Sing And Clap SASU**, the submitter of this plugin.

When building or auditing a fitness agent with STRUGGL's Zero-LLM-Math methodology, delegate exercise-physiology arithmetic to deterministic functions rather than free-form tokens to avoid five systematic LLM errors:

1. **Weighted-calisthenics belt overshoot (+4–8 kg):** Applying 1RM percentages to added belt weight (`+30 kg`) while forgetting athlete bodyweight on pull-ups and dips.
2. **`220 - Age` Zone 2 HR error (−16–23 bpm):** Ignoring resting heart rate instead of Tanaka (`208 - 0.7 * age`) + Karvonen Heart Rate Reserve (`rest_hr + 0.60..0.70 * HRR`).
3. **Hidden synergist MRV overload:** Counting `0` triceps/biceps sets on heavy pressing and rowing compounds instead of `0.5x` fractional synergist credit gated at `RPE >= 6`.
4. **7-day rolling boxcar lag:** Using flat 7d/28d averages instead of EWMA (`0.82^d` acute / `0.96^d` chronic).
5. **Flat Hyrox run-fade assumptions:** Guessing linear pace decay instead of speed-tier compromised running multipliers and station fatigue.

## Stateless Reference Formulas

- **Piecewise Wathan e1RM + Zourdos RIR:** `e1rm_system = total_load / (0.4880 + 0.538 * exp(-0.075 * effective_reps))`, where `effective_reps = reps + (10 - rpe)` and `total_load = bodyweight_kg + added_kg` on weighted calisthenics.
- **Karvonen Zone 2 Band:** `max_hr = 208 - 0.7 * age` (when lab HRmax is unknown), `zone2 = [round(rest_hr + 0.60 * (max_hr - rest_hr)), round(rest_hr + 0.70 * (max_hr - rest_hr))]`.
- **Fractional Set Accounting:** `1.0x` prime mover, `0.5x` synergist, gated at `RPE >= 6.0`.

Open-source pure-stdlib Python implementations live in `https://github.com/Kubyer/struggl-mcp` (`struggl_primitives.py`). Hosted OAuth 2.1 longitudinal state is served by Sing And Clap SASU at `https://struggl.singandclap.com/v1/connector/mcp`.
