---
command: /startup-assessment
description: Run a full startup assessment — stage detection + funding readiness score + initial recommendations. Use when starting fresh with a new founder.
agent: founder-analyst
---

# /startup-assessment

Runs the complete startup intake and produces:
1. Startup stage classification (0-5)
2. Funding readiness score (0-100)
3. Top 3 immediate actions
4. Recommended next command

## Behavior

1. Check `.claude/context/idea.md` and `build.md` for existing context.
2. If no context: run the 12-question interview from startup-discovery.md (one question at a time).
3. If context exists: confirm key facts, ask only for missing data points.
4. Run stage detection via startup-stage-detection.md.
5. Compute funding readiness score via funding-readiness.md.
6. Output full assessment.
7. Ask: "Would you like grant matches, accelerator matches, or your 90-day roadmap next?"

## Output

```
STARTUP ASSESSMENT COMPLETE

Stage: [X] — [Name]
Score: [X]/100 — [Band]

Next 3 actions (this week):
1. [specific action]
2. [specific action]
3. [specific action]

Recommend next: /find-grants | /accelerator-match | /funding-roadmap
```
