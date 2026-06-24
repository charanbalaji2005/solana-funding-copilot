---
command: /accelerator-match
description: Generate ranked accelerator matches. Requires funding readiness score >= 61.
agent: accelerator-advisor
---

# /accelerator-match

Produces ranked accelerator recommendations with fit scores, terms, timelines, and application strategies.

## Gate Check

If score < 61: "You need a score of 61+ before accelerator applications are worth pursuing. Your current score is [X]. Here is what to fix first: [top gap]."

## Output

Ranked accelerator list using the output format from accelerator-matching.md:
- Top 2 recommended accelerators (fit score, terms, next cohort, strategy)
- NOT recommended programs (with reasons)
- Dilutive vs non-dilutive recommendation
