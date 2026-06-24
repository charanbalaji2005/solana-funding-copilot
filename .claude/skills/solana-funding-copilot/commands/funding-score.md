---
command: /funding-score
description: Fast-path funding readiness score computation. Use when the founder only wants their score, not the full assessment workflow.
agent: funding-strategist
---

# /funding-score

Computes the funding readiness score from existing context or a quick 5-question intake.

## Fast Intake (if no context)

Ask only:
1. What does it do and who is it for?
2. Is it deployed? (idea / devnet / mainnet + program ID)
3. How many real external users or what is the TVL?
4. How big is the team and are they full-time?
5. Is the repo public and does it have documentation?

## Output

```
FUNDING READINESS SCORE: [X]/100
Band: [Band Name]

  Team Quality:     [X]/25 — [reason]
  Product Maturity: [X]/25 — [reason]
  Traction:         [X]/20 — [reason]
  Community:        [X]/15 — [reason]
  Documentation:    [X]/15 — [reason]

Top gap: [single most impactful thing to improve]
Recommended path: [specific program or action]
```
