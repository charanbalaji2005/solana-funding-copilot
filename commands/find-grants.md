---
command: /find-grants
description: Generate ranked grant matches with fit rationale. Requires startup context or will run quick intake.
agent: grant-advisor
---

# /find-grants

Produces ranked grant recommendations with fit scores, application tips, and sequencing advice.

## Requires

Funding readiness score (will run /funding-score first if missing).
Startup category (DeFi / NFT / infrastructure / gaming / DePIN / consumer / cross-chain).

## Output

Ranked grant list using the output format from grant-matching.md:
- Top 3 recommended grants (fit score, rationale, tip)
- Explicitly excluded grants (with reason)
- Application sequence recommendation
- Total hours to apply estimate
