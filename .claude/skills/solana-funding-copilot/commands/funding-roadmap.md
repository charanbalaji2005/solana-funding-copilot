---
command: /funding-roadmap
description: Generate a 30/60/90-day funding action plan based on current score and stage.
agent: funding-strategist
---

# /funding-roadmap

Generates a concrete, week-by-week funding roadmap using the template matched to the founder's score band.

## Requires

All of: funding readiness score, stage classification, top grant matches, top accelerator matches.
Will run missing modules first if needed.

## Output

Full roadmap using the output format from funding-roadmap.md:
- 30-day section (weeks 1-4 with specific weekly actions)
- 60-day section (weeks 5-8)
- 90-day section (weeks 9-12)
- Day 90 score projection
- Success criteria for each horizon
