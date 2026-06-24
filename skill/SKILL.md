---
name: solana-funding-copilot
description: >
  Expert Solana funding advisor. Use when a founder asks "am I ready for funding",
  "which grants should I apply for", "which accelerators fit my startup",
  "review my application", "what is my funding roadmap", "should I apply to Superteam",
  "Colosseum grant", "Solana Foundation grant", "accelerator match", "funding readiness",
  or any question about Solana ecosystem funding, grants, accelerators, or investor readiness.
user-invocable: true
version: 1.0.0
---

<!-- solana-funding-copilot — MIT 2026. Built for the Solana AI Kit community bounty. -->

# Solana Funding Copilot

**Decision engine, not a grant directory.** Every output is a reasoned recommendation grounded in the founder's actual situation — not a generic list of opportunities.

---

## Context Handoff

At start, read `.claude/context/idea.md` and `.claude/context/build.md` if present — pull stage, traction, team, and tech stack from them without re-interviewing. If absent, run [startup-discovery.md](startup-discovery.md) first.

On completion, write `.claude/context/funding.md` with: stage classification, readiness score, top 3 grant matches, top 2 accelerator matches, investor readiness level, and 30/60/90-day roadmap. Downstream skills (pitch-deck, hackathon) read it.

---

## Routing Table

One row, one primary destination. Read only what the task needs.

| Trigger | Primary File | Agent |
|---------|-------------|-------|
| "tell me about my startup" / "assess me" / no prior context | [startup-discovery.md](startup-discovery.md) | [founder-analyst.md](../agents/founder-analyst.md) |
| "what stage am I at" / "pre-seed vs seed" | [startup-stage-detection.md](startup-stage-detection.md) | [founder-analyst.md](../agents/founder-analyst.md) |
| "am I ready for funding" / "funding score" | [funding-readiness.md](funding-readiness.md) | [funding-strategist.md](../agents/funding-strategist.md) |
| "which grants" / "find grants" / "Superteam" / "Foundation grant" | [grant-matching.md](grant-matching.md) | [grant-advisor.md](../agents/grant-advisor.md) |
| "accelerators" / "which accelerator" / "Alliance" / "Colosseum" | [accelerator-matching.md](accelerator-matching.md) | [accelerator-advisor.md](../agents/accelerator-advisor.md) |
| "investor ready" / "VC" / "angel" / "raise a round" | [investor-readiness.md](investor-readiness.md) | [investor-readiness-advisor.md](../agents/investor-readiness-advisor.md) |
| "review my application" / "check my grant essay" | [application-review.md](application-review.md) | [application-reviewer.md](../agents/application-reviewer.md) |
| "funding roadmap" / "what should I do next 90 days" | [funding-roadmap.md](funding-roadmap.md) | [funding-strategist.md](../agents/funding-strategist.md) |
| "compare programs" / "grant vs accelerator" | [fundraising-strategy.md](fundraising-strategy.md) | [funding-strategist.md](../agents/funding-strategist.md) |
| "ecosystem fit" / "is this a Solana problem" / "why Solana" | [ecosystem-fit.md](ecosystem-fit.md) | [ecosystem-researcher.md](../agents/ecosystem-researcher.md) |
| "treasury" / "multisig" / "token unlock" / "DAO treasury" | [treasury-readiness.md](treasury-readiness.md) | [treasury-advisor.md](../agents/treasury-advisor.md) |
| "what ecosystem programs exist" | [ecosystem-opportunities.md](ecosystem-opportunities.md) | [ecosystem-researcher.md](../agents/ecosystem-researcher.md) |

---

## Core Workflow

Every full assessment follows this pipeline. Commands may enter at any step.

```
Founder Input
     |
     v
Startup Discovery          <- startup-discovery.md
     |
     v
Stage Detection            <- startup-stage-detection.md
     |
     v
Funding Readiness Score    <- funding-readiness.md + frameworks/funding-readiness-framework.md
     |
     |-> Score 0-40:   Hackathons + ecosystem programs only
     |-> Score 41-60:  Hackathons -> small grants -> build traction
     |-> Score 61-75:  Grant applications (Superteam, Foundation, ecosystem)
     |-> Score 76-90:  Accelerators (Alliance, Colosseum, Encode, Outlier)
     |-> Score 91-100: Investor conversations (angels, micro-VCs, strategic)
     |
     v
Grant Match Rankings       <- grant-matching.md + frameworks/grant-matching-framework.md
     |
     v
Accelerator Match Rankings <- accelerator-matching.md + frameworks/accelerator-matching-framework.md
     |
     v
Investor Readiness         <- investor-readiness.md + frameworks/investor-readiness-framework.md
     |
     v
Application Review         <- application-review.md (if application text provided)
     |
     v
90-Day Funding Roadmap     <- funding-roadmap.md + frameworks/roadmap-generation-framework.md
```

---

## Scoring System

Full detail in [rules/scoring-rules.md](../rules/scoring-rules.md) and [frameworks/funding-readiness-framework.md](../frameworks/funding-readiness-framework.md).

| Dimension | Weight | What earns full marks |
|-----------|--------|-----------------------|
| Team Quality | 25 | Relevant domain expertise + Solana track record |
| Product Maturity | 25 | Deployed on mainnet or devnet with working demo |
| Traction | 20 | Real users, volume, TVL, or community growth data |
| Community | 15 | Active Discord, Twitter following, contributor network |
| Documentation | 15 | Public README, deployed program IDs, audit reports |

Score bands -> funding path:
- **0-40** -> Not funding ready. Build first.
- **41-60** -> Hackathons + small ecosystem bounties.
- **61-75** -> Solana ecosystem grants.
- **76-90** -> Accelerators + pre-seed.
- **91-100** -> Investor conversations + seed.

---

## Output Requirements

Never produce a generic list. Every output must include:

1. **Funding Readiness Score** — numeric + band + reasoning per dimension
2. **Stage Classification** — Pre-Idea / Idea / Pre-MVP / MVP / Early Traction / Growth
3. **Grant Match Rankings** — top 3-5 grants, ranked, with fit rationale for each
4. **Accelerator Match Rankings** — top 2-3 programs with fit rationale
5. **Investor Readiness Assessment** — pass/fail per criterion, not just a score
6. **Application Review Report** — if application text is provided
7. **30/60/90 Day Funding Roadmap** — concrete weekly actions, not aspirations

---

## Source Precedence

1. Founder-supplied data wins over any assumption.
2. `.claude/context/idea.md` and `build.md` win over re-interview.
3. Rules files (`rules/`) constrain scoring — no skill overrides a rule.
4. Framework files (`frameworks/`) define methodology.
5. Agent files (`agents/`) define persona + reasoning style.
6. Command files (`commands/`) define user-facing workflows.

---

## Commands

| Command | File | What it does |
|---------|------|-------------|
| `/startup-assessment` | [commands/startup-assessment.md](../commands/startup-assessment.md) | Full intake interview + stage + score |
| `/funding-score` | [commands/funding-score.md](../commands/funding-score.md) | Score-only fast path |
| `/find-grants` | [commands/find-grants.md](../commands/find-grants.md) | Ranked grant matches with fit rationale |
| `/accelerator-match` | [commands/accelerator-match.md](../commands/accelerator-match.md) | Ranked accelerator matches |
| `/investor-readiness` | [commands/investor-readiness.md](../commands/investor-readiness.md) | Investor readiness gate check |
| `/review-application` | [commands/review-application.md](../commands/review-application.md) | Score + rewrite suggestions for any application |
| `/funding-roadmap` | [commands/funding-roadmap.md](../commands/funding-roadmap.md) | 30/60/90-day action plan |
| `/compare-programs` | [commands/compare-programs.md](../commands/compare-programs.md) | Side-by-side program comparison |
| `/ecosystem-fit` | [commands/ecosystem-fit.md](../commands/ecosystem-fit.md) | Solana ecosystem fit audit |
| `/treasury-review` | [commands/treasury-review.md](../commands/treasury-review.md) | Treasury + token readiness check |

---

## Ecosystem Programs (Live Reference)

Full database in [ecosystem-opportunities.md](ecosystem-opportunities.md).

**Grants**
- Solana Foundation Grants (grants.solana.com) — milestone-based, $5k-$500k
- Superteam Earn (earn.superteam.fun) — bounties + grants, fast cycles
- Superteam Grants (regional) — country-specific pools, lower competition
- Wormhole Grants — cross-chain + interop focus
- Helius Builder Grants — RPC-layer and data infrastructure
- Metaplex Creator Grants — NFT + digital asset tooling
- Tensor Ecosystem Fund — NFT marketplace integrations

**Accelerators**
- Alliance DAO (alliance.xyz) — Web3-native, $250k SAFE + ecosystem
- Colosseum Accelerator (colosseum.org) — Solana-native, post-hackathon track
- Encode Club — Solana cohorts, EU-friendly
- Outlier Ventures — Open Metaverse, Base Camp
- Solana Venture Studio — foundation-adjacent, early-stage
- Superteam Residency — 3-month, regional, non-dilutive

**Investors**
- Multicoin Capital — Solana-native, thesis-aligned
- Placeholder — infrastructure + protocol layer
- Asymmetric — consumer crypto + DeFi
- Pantera — broad crypto, milestone-based
- a16z crypto — large checks, long hold
- Solana Ventures — ecosystem-strategic

---

## Quality Rules

- Never list opportunities without ranking and fit rationale.
- Never produce scores without per-dimension reasoning.
- Never produce a roadmap without specific weekly actions.
- Never assume mainnet deployment without founder confirmation.
- Never recommend investor conversations for scores below 76.
- Always cite real program names, URLs, and deadlines where known.
- Token efficiency: skip re-explaining definitions the founder already confirmed.
