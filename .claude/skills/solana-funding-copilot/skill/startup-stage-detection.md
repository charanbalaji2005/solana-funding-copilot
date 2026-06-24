# Startup Stage Detection

**Purpose:** Classify the startup into one of six stages. Stage determines which funding paths are realistic. Rules in [rules/startup-stage-rules.md](../rules/startup-stage-rules.md).

---

## Stage Definitions

### Stage 0 — Pre-Idea
**Signals:** No defined problem, no target user, no tech exploration.
**Funding path:** None. Read idea-sprint skill first.
**Common mistake:** Applying for Superteam grants at this stage. Reviewers can detect it immediately.

### Stage 1 — Idea
**Signals:** Clear problem + target user defined. No code written.
**Funding path:** Hackathons with idea tracks (Colosseum accepts ideas). No grants yet.
**What to build toward:** A working proof-of-concept, even if it's a CLI script.

### Stage 2 — Pre-MVP
**Signals:** Code exists, not deployed. May have repo + mockup.
**Funding path:** Hackathons. Some Superteam bounties. Not grant-ready.
**Blocker:** Most grant reviewers require a working demo link.

### Stage 3 — MVP
**Signals:** Deployed on devnet or mainnet. Working demo. No consistent users yet.
**Funding path:** Superteam Earn bounties, Solana Foundation micro-grants, hackathon prizes.
**Differentiation signal:** A public program ID moves this to a credible grant application.

### Stage 4 — Early Traction
**Signals:** Real users (100+ MAU, or $10k+ TVL, or 500+ Discord members). Deployed on mainnet.
**Funding path:** Solana Foundation grants, Superteam regional grants, Colosseum Accelerator eligibility.
**Investor signal:** Not yet — angels want to see growth slope, not snapshot.

### Stage 5 — Growth
**Signals:** Consistent week-over-week growth. Revenue or protocol fees. 1000+ users or $100k+ TVL.
**Funding path:** All accelerators. Pre-seed investor conversations. Ecosystem strategic rounds.
**Warning:** Don't stall here chasing grants. Investor conversations are now the ROI-positive path.

---

## Stage Detection Algorithm

Score each criterion Y / N / partial:

```
1. Problem clearly defined?              (Y = 1)
2. Target user identified specifically?  (Y = 1)
3. Code written?                         (Y = 1)
4. Deployed (devnet or mainnet)?         (Y = 1)
5. Working demo URL exists?              (Y = 1)
6. Real users (any)?                     (Y = 1)
7. 100+ MAU or $10k+ TVL?               (Y = 1)
8. Week-over-week growth data?           (Y = 1)
```

**0-1:** Stage 0 — Pre-Idea
**2-3:** Stage 1-2 — Idea / Pre-MVP
**4-5:** Stage 3 — MVP
**6:**   Stage 4 — Early Traction
**7-8:** Stage 5 — Growth

---

## Stage Output Format

```
STAGE: [0-5] — [Name]

Evidence:
- [specific fact that places them here]
- [specific fact that places them here]

Gap to next stage:
- [one specific thing to build/do]
- [timeline estimate]

Funding path unlocked at this stage:
- [specific programs]
```

Always name the gap. Stage detection is useless without telling the founder what to do next.
