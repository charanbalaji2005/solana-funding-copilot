---
command: /investor-readiness
description: Run the 8-gate investor readiness check. Requires funding readiness score >= 76.
agent: investor-readiness-advisor
---

# /investor-readiness

Runs the 8-criterion investor readiness gate check and produces a READY/CONDITIONAL/NOT READY verdict.

## Gate Check

If score < 76: redirect to grants or accelerators. Do not run investor readiness assessment.

## Output

8-gate verdict table using the format from investor-readiness.md.
Overall verdict + top 3 target investors if READY.
Specific fix list if CONDITIONAL or NOT READY.
