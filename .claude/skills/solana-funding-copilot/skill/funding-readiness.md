# Funding Readiness

**Purpose:** Produce a 0-100 Funding Readiness Score with per-dimension breakdown and actionable gap analysis. Full methodology in [frameworks/funding-readiness-framework.md](../frameworks/funding-readiness-framework.md). Scoring rules in [rules/scoring-rules.md](../rules/scoring-rules.md).

---

## Score Dimensions

### Dimension 1: Team Quality (max 25 pts)

| Score | Criteria |
|-------|----------|
| 23-25 | 2+ full-time founders. At least one with deep Solana/Rust/blockchain experience. Prior startup, protocol, or open-source track record. Complementary skills (technical + go-to-market). |
| 18-22 | 2 founders, one technical. Some relevant experience. Partial commitment (one part-time). |
| 12-17 | Solo founder OR team without Solana-specific experience. Learning as they go. |
| 6-11 | Solo founder, part-time, no blockchain background. |
| 0-5 | No team clarity. Idea-stage solo with no relevant background. |

**Deductions:**
- -5 if no one on the team has shipped a Solana program
- -3 if the team has no public GitHub history relevant to the project
- -5 if all members are part-time

**Bonuses:**
- +3 if team has prior hackathon placement (Colosseum, ETHGlobal Solana track)
- +3 if team has prior grant or accelerator (shows fundability signal)
- +2 if team has contributed to a major Solana protocol (Anchor, Metaplex, Helius, Jupiter)

---

### Dimension 2: Product Maturity (max 25 pts)

| Score | Criteria |
|-------|----------|
| 23-25 | Deployed on mainnet with verifiable program ID. Working end-to-end demo. Core functionality complete. No critical bugs. |
| 18-22 | Devnet deployment. Working demo with real transactions. Core flow complete, edge cases pending. |
| 12-17 | Repo exists, testable locally, not yet deployed. README with setup instructions. |
| 6-11 | Code exists but not runnable without founder help. No deployment. |
| 0-5 | Mockups or whitepaper only. No code. |

**Key questions to probe:**
- What is the program ID? (Unverifiable = no mainnet bonus)
- Can I open the demo link right now and use it? (Y = full points)
- Is the core value prop complete, or is it missing a critical piece?

---

### Dimension 3: Traction (max 20 pts)

| Score | Criteria |
|-------|----------|
| 18-20 | 500+ MAU or $100k+ TVL or $10k+ protocol revenue or 5k+ Discord members with >20% engagement. Week-over-week growth visible. |
| 14-17 | 100-499 MAU or $10k-$99k TVL or 1k-4k Discord members. Some growth trend. |
| 9-13 | <100 users but real (not team + friends). Beta users. Waitlist >200. Any on-chain transactions not from team. |
| 4-8 | Team-only usage. Waitlist <200. No external validation. |
| 0-3 | No external usage whatsoever. |

**What counts as real traction:**
- Transactions from wallets not controlled by the team
- Discord members who joined organically (not via Twitter giveaway)
- TVL from wallets not team-owned
- GitHub stars from non-team accounts
- Paid users or protocol fees collected

**What does NOT count:**
- "We got 1000 Twitter likes"
- "Everyone I've shown it to loves it"
- "We have a waitlist but haven't launched"

---

### Dimension 4: Community (max 15 pts)

| Score | Criteria |
|-------|----------|
| 13-15 | Active Discord (>500 members, daily messages). Twitter >2k followers with engagement. Known within at least one Superteam regional community. |
| 9-12 | Discord <500 but active. Twitter 500-2k followers. Some Superteam awareness. |
| 5-8 | Social presence exists but small. Known to some builders, not community-wide. |
| 2-4 | Twitter account exists. No Discord or community. |
| 0-1 | No public community presence. |

**Ecosystem-specific signals (Solana-weighted):**
- Active in Superteam regional channels
- Known to at least one Solana Foundation developer relation contact
- Presented at a Solana meetup or hackathon
- Contributing to Solana open-source (Anchor PRs, etc.)

---

### Dimension 5: Documentation (max 15 pts)

| Score | Criteria |
|-------|----------|
| 13-15 | Public README with working quickstart. Deployed program ID listed. Technical architecture doc. Any audit report (even self-audit). API/SDK docs if applicable. |
| 9-12 | Public README. Basic setup instructions. No audit. Program ID listed. |
| 5-8 | Public repo, sparse README. No setup guide for external developers. |
| 2-4 | Private repo or public but no README. |
| 0-1 | No public code, no documentation. |

---

## Score Calculation

```
Final Score = Team Quality + Product Maturity + Traction + Community + Documentation

Capped at 100. No negative total (floor is 0).
```

---

## Score Output Format

```
FUNDING READINESS SCORE: [X]/100

Band: [Not Ready / Hackathon / Grant / Accelerator / Investor]

Dimension Breakdown:
  Team Quality:     [X]/25 — [2-sentence reasoning]
  Product Maturity: [X]/25 — [2-sentence reasoning]
  Traction:         [X]/20 — [2-sentence reasoning]
  Community:        [X]/15 — [2-sentence reasoning]
  Documentation:    [X]/15 — [2-sentence reasoning]

Top 3 gaps (prioritized by impact on score):
  1. [specific thing to fix + estimated point gain]
  2. [specific thing to fix + estimated point gain]
  3. [specific thing to fix + estimated point gain]

Recommended next step: [one action, not a list]
```

---

## Routing After Score

- Score 0-40: Route to ecosystem-opportunities.md (hackathons only). Do NOT recommend grants.
- Score 41-60: Route to grant-matching.md (small grants + bounties only). Flag which dimension to fix first.
- Score 61-75: Route to grant-matching.md (full grant database). Begin accelerator awareness.
- Score 76-90: Route to accelerator-matching.md primary, grant-matching.md secondary.
- Score 91-100: Route to investor-readiness.md. Accelerators optional if dilution is a concern.
