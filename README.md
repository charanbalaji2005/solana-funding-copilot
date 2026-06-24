# Solana Funding Copilot

> An expert AI skill that turns any coding agent into a Solana funding advisor.

Built for the [Solana AI Kit](https://github.com/sendaifun/solana-ai-kit) community bounty.

---

## What This Is

A production-grade AI skill that coding agents (Claude Code, Cursor, Codex, Gemini CLI) can load on demand to advise Solana founders on funding strategy.

This is not a grant directory. It is a decision engine.

```
Founder Input
     |
     v
Startup Discovery & Stage Detection
     |
     v
Funding Readiness Score (0-100)
     |
     v
Grant Match Rankings
     |
     v
Accelerator Match Rankings
     |
     v
Investor Readiness Assessment
     |
     v
Application Review
     |
     v
30/60/90-Day Funding Roadmap
```

---

## What It Produces

Every session produces:

| Output | Description |
|--------|-------------|
| **Funding Readiness Score** | 0-100 score across 5 dimensions with per-dimension reasoning |
| **Stage Classification** | Pre-Idea through Growth, with gap analysis |
| **Grant Match Rankings** | Top grants ranked by fit score with application tips |
| **Accelerator Match Rankings** | Top accelerators ranked by fit with application strategies |
| **Investor Readiness Assessment** | 8-gate pass/fail check |
| **Application Review Report** | Line-level feedback with before/after rewrites |
| **30/60/90 Day Roadmap** | Weekly actions tied to specific programs and milestones |

---

## Quick Start

### Install

```bash
chmod +x install.sh && ./install.sh
```

Or manually copy the `skill/` directory into your `.claude/skills/` folder.

### Use in Claude Code

```
/startup-assessment
```

Or ask naturally:
- "Am I ready for funding?"
- "Which Solana grants should I apply for?"
- "Review my grant application"
- "Build me a 90-day funding roadmap"

---

## Commands

| Command | What it does |
|---------|-------------|
| `/startup-assessment` | Full intake + stage + score |
| `/funding-score` | Fast score computation |
| `/find-grants` | Ranked grant matches |
| `/accelerator-match` | Ranked accelerator matches |
| `/investor-readiness` | 8-gate investor readiness check |
| `/review-application` | Score + rewrite suggestions for any application |
| `/funding-roadmap` | 30/60/90-day action plan |
| `/compare-programs` | Side-by-side program comparison |
| `/ecosystem-fit` | Solana ecosystem fit audit |
| `/treasury-review` | Treasury + token readiness check |

---

## Scoring System

| Dimension | Weight |
|-----------|--------|
| Team Quality | 25 pts |
| Product Maturity | 25 pts |
| Traction | 20 pts |
| Community | 15 pts |
| Documentation | 15 pts |
| **Total** | **100 pts** |

| Score | Band | Path |
|-------|------|------|
| 0-40 | Not Ready | Build first |
| 41-60 | Hackathon | Superteam Earn + hackathons |
| 61-75 | Grant | Foundation + ecosystem grants |
| 76-90 | Accelerator | Alliance, Colosseum, Encode |
| 91-100 | Investor | Angels + VCs |

---

## Ecosystem Coverage

**Grants:** Solana Foundation, Superteam Earn, Superteam Regional (10+ countries), Helius, Metaplex, Wormhole, Tensor, Jupiter, Marinade, Kamino, Drift, Pyth, Switchboard, Light Protocol, Squads, and more.

**Accelerators:** Colosseum Accelerator, Superteam Residency, Alliance DAO, Encode Club, Outlier Ventures, Y Combinator, and others.

**Investors:** Multicoin Capital, Placeholder, Asymmetric, Pantera, Solana Ventures, a16z crypto, Hack VC, Robot Ventures, Anagram, and more.

---

## Repository Structure

```
solana-funding-copilot/
  README.md
  LICENSE
  install.sh
  CHANGELOG.md

  skill/
    SKILL.md                     <- Main routing hub (load this first)
    startup-discovery.md
    startup-stage-detection.md
    funding-readiness.md
    grant-matching.md
    accelerator-matching.md
    investor-readiness.md
    application-review.md
    ecosystem-opportunities.md
    fundraising-strategy.md
    funding-roadmap.md
    treasury-readiness.md
    ecosystem-fit.md

  agents/
    founder-analyst.md
    grant-advisor.md
    accelerator-advisor.md
    funding-strategist.md
    investor-readiness-advisor.md
    application-reviewer.md
    treasury-advisor.md
    ecosystem-researcher.md

  commands/
    startup-assessment.md
    funding-score.md
    find-grants.md
    accelerator-match.md
    investor-readiness.md
    review-application.md
    funding-roadmap.md
    compare-programs.md
    ecosystem-fit.md
    treasury-review.md

  rules/
    scoring-rules.md
    startup-stage-rules.md
    grant-ranking-rules.md
    accelerator-ranking-rules.md
    investor-readiness-rules.md
    application-review-rules.md
    roadmap-rules.md
    treasury-rules.md

  frameworks/
    startup-stage-framework.md
    funding-readiness-framework.md
    grant-matching-framework.md
    accelerator-matching-framework.md
    investor-readiness-framework.md
    ecosystem-fit-framework.md
    application-scoring-framework.md
    roadmap-generation-framework.md
    treasury-risk-framework.md
```

---

## Contributing

This skill is designed for inclusion in the official Solana AI Kit. Contributions welcome via PR.

**To add a new grant program:** Update `skill/ecosystem-opportunities.md` and `skill/grant-matching.md`.
**To add a new accelerator:** Update `skill/accelerator-matching.md` and `skill/ecosystem-opportunities.md`.
**To update scoring rules:** Edit `rules/scoring-rules.md` — rules override all skill files.

---

## License

MIT. See LICENSE.
# solana-funding-copilot
