# Grant Matching Framework

**Methodology for ranking grants by fit, not by prize size.**

---

## Fit Score Dimensions (15 points max)

### 1. Technical Fit (0-3)
Does the project's technical approach match what this grant funds?

| Score | Meaning |
|-------|---------|
| 3 | Project is in the exact technical category the grant targets (e.g., NFT tooling for Metaplex grants) |
| 2 | Project overlaps with the category but is not a direct match |
| 1 | Project can make a case for fit but it requires stretching |
| 0 | No technical alignment |

### 2. Stage Fit (0-3)
Is the project at the stage this grant typically accepts?

| Score | Meaning |
|-------|---------|
| 3 | Project is exactly at the target stage (e.g., MVP for Foundation micro-grants) |
| 2 | One stage above or below the sweet spot |
| 1 | Two stages away — application possible but weak |
| 0 | Stage mismatch makes acceptance unlikely |

### 3. Team Credibility (0-3)
Does this team have the history to execute what they're proposing?

| Score | Meaning |
|-------|---------|
| 3 | Prior grant wins, hackathon placements, or shipped protocols directly relevant |
| 2 | Some relevant history — adjacent experience or smaller wins |
| 1 | No prior track record but team quality is solid |
| 0 | No evidence of execution ability |

### 4. Ecosystem Angle (0-3)
Does the project benefit the Solana ecosystem beyond the team?

| Score | Meaning |
|-------|---------|
| 3 | Clear public-good benefit: open tooling, SDK, protocol primitive, or user onboarding at scale |
| 2 | Benefit exists but is narrow or indirect |
| 1 | Benefit exists but mainly for the team's own users |
| 0 | No ecosystem benefit beyond the team |

### 5. Milestone Clarity (0-3)
Can the team define 3 concrete, verifiable milestones?

| Score | Meaning |
|-------|---------|
| 3 | Milestones are specific, time-bound, and independently verifiable |
| 2 | Milestones exist but need sharpening |
| 1 | Milestones are vague (e.g., "build the product") |
| 0 | No milestones defined |

---

## Grant Fit Ranking Formula

```
Fit Score = Technical Fit + Stage Fit + Team Credibility + Ecosystem Angle + Milestone Clarity

ROI Score = Fit Score × (1 + log10(Grant Amount / 1000)) / Application Hours
```

Rank by Fit Score primarily. When Fit Scores are within 2 points of each other, apply ROI Score as the tiebreaker.

---

## Application Hour Estimates

| Grant | Estimated Hours |
|-------|----------------|
| Superteam Earn bounty | 2-4 hours |
| Superteam regional grant | 4-8 hours |
| Protocol grants (Helius, Metaplex, Tensor) | 6-12 hours |
| Solana Foundation grant | 12-20 hours |
| Foundation milestone-based grant | 20-40 hours (ongoing reporting) |
| Alliance DAO (includes interviews) | 15-25 hours |
| Colosseum Accelerator | 10-15 hours |

Include these estimates in grant match recommendations. Founders systematically underestimate application effort.

---

## Category-to-Grant Mapping

Use this mapping to pre-filter the grant database before scoring.

| Project Category | Relevant Grants (priority order) |
|-----------------|----------------------------------|
| DeFi / AMM / Perps | Foundation, Jupiter, Drift, Kamino |
| NFT / Digital Assets | Metaplex, Tensor, Foundation |
| Infrastructure / Tooling | Foundation, Helius, Foundation Dev |
| Cross-chain / Bridge | Wormhole, Foundation |
| Gaming | MagicBlock, Foundation, Solana Mobile |
| DePIN | Helium, io.net, Foundation |
| Consumer / Social | Superteam, Foundation, Solana Mobile |
| ZK / Privacy | Light Protocol, Foundation |
| Oracle / Data | Pyth, Switchboard, Foundation |
| DAO / Governance | Squads, Foundation |
| RWA | Foundation, Wormhole |
| Liquid Staking | Marinade, Foundation |

---

## Grant Conflict Rules

The following grant combinations should not be run simultaneously (reviewer overlap or explicit exclusivity):

- Solana Foundation grant + Solana Foundation accelerator (same review pool)
- Two Superteam regional grants for the same project (only one region per project)

All other combinations are parallel-safe.
