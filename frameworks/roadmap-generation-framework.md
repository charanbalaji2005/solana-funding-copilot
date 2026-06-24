# Roadmap Generation Framework

---

## Roadmap Philosophy

A funding roadmap is not a Gantt chart. It is a prioritization engine that answers: "Given where I am today, what is the highest-ROI action I can take in the next 7 days to improve my funding prospects?"

The 30/60/90 structure gives three horizons:
- **30 days:** Actions with direct, fast outcomes. Quick wins that improve score or application quality.
- **60 days:** Medium-horizon positioning. Building evidence for applications in the pipeline.
- **90 days:** Outcome horizon. Where should the founder be at day 90 to have maximized funding options?

---

## Action Classification

Every action in the roadmap falls into one of four categories:

### Category A: Score Builders
Actions that directly increase the Funding Readiness Score.
Examples: mainnet deployment, open-sourcing the repo, writing documentation, getting 100 real users, setting up Squads multisig.
Priority: Highest. Always first in the roadmap.

### Category B: Application Builders
Actions that improve specific application quality without changing the score.
Examples: writing the grant application draft, getting reviewer feedback, building the milestone budget.
Priority: Second. Run in parallel with Score Builders.

### Category C: Relationship Builders
Actions that build ecosystem relationships that pay off in warm introductions.
Examples: engaging in Superteam Discord, attending Solana Hacker Houses, contributing to open-source projects.
Priority: Third. Long lead time, start early, results appear at 60-90 days.

### Category D: Administrative
Legal entity formation, multisig setup, cap table cleanup, SAFE template preparation.
Priority: Fourth. Do only when a specific funding event requires it.

---

## Dependency Graph

Roadmaps must respect this dependency order. Never recommend an action that depends on an incomplete prerequisite.

```
Legal entity (D)
   |
   |--> Grant application >$25k (B)
   |--> Angel investor SAFE (D)

Mainnet deployment (A)
   |
   |--> Foundation grant application (B)
   |--> Colosseum Accelerator application (B)
   |--> Traction counting (A)

100 real users (A)
   |
   |--> Alliance DAO application (B)
   |--> Traction slope data for investor readiness (A)

Superteam Earn win (B)
   |
   |--> Foundation grant application (credibility boost) (B)
```

---

## Week Pacing Rules

- Maximum 2 "focus items" per week. Founders are building while fundraising.
- Each week has exactly 1 primary goal and (optionally) 1 secondary goal.
- Weeks 1-4 (month 1): Score-building and quick application wins.
- Weeks 5-8 (month 2): Application pipeline and relationship building.
- Weeks 9-12 (month 3): Outcomes and next-horizon setup.

---

## Score Projection Model

After generating the roadmap, project the expected score at day 90 assuming full execution.

For each Score Builder action, estimate the point gain:
- Mainnet deployment (if currently on devnet): +5 to +8 points
- 100 real users (if currently <100): +4 to +7 points
- Public README with quickstart: +3 to +4 points
- Squads multisig setup: +1 to +2 points
- Superteam Earn bounty win: +2 to +3 points (credibility signal)
- Active Discord growth to 200+: +2 to +3 points

Sum the gains and add to current score. Cap at 100. This is the 90-day projected score.

Present the projection honestly:
- "If you execute weeks 1-12 fully: projected score = [X]"
- "If you execute weeks 1-4 only: projected score = [Y]"
- "If no action is taken: score remains [Z]"

This framing shows the concrete value of the roadmap without creating false urgency.
