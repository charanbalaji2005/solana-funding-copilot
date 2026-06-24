# Funding Readiness Framework

**Methodology for computing the 0-100 Funding Readiness Score.**

---

## Framework Philosophy

The score measures investor and grant committee confidence — not the quality of the idea itself. A brilliant idea with no team, no deployment, and no community is 0-ready. A mediocre execution with a strong team, mainnet presence, and real users is 70-ready.

This distinction is intentional. Funding decisions are made on evidence, not potential. The framework scores what funders can verify — not what the founder believes will be true.

---

## Dimension 1: Team Quality (25 points)

### Base Score Calculation

Start at 0. Add points for each confirmed attribute:

| Attribute | Points |
|-----------|--------|
| 2+ full-time founders | +8 |
| At least 1 founder with Solana/Rust experience | +6 |
| Team has shipped something publicly before | +5 |
| Complementary skill coverage (tech + GTM) | +4 |
| Prior startup or protocol experience | +2 |

### Deductions

| Condition | Deduction |
|-----------|-----------|
| All founders part-time | -5 |
| No public GitHub history for this project | -3 |
| No one has deployed a Solana program before | -5 |

### Bonuses (max +6 total)

| Signal | Bonus |
|--------|-------|
| Prior Colosseum hackathon placement | +3 |
| Prior grant or accelerator (any) | +3 |
| Core contributor to major Solana protocol | +2 |
| Published Solana technical content (tutorials, audits) | +1 |

### Cap: 25 points maximum.

---

## Dimension 2: Product Maturity (25 points)

### Maturity Ladder

| Status | Base Score |
|--------|-----------|
| Idea only / whitepaper | 0-3 |
| Code exists, not runnable without help | 4-7 |
| Runnable locally, no deployment | 8-11 |
| Devnet deployment, working demo | 12-17 |
| Mainnet deployment, verifiable program ID | 18-22 |
| Mainnet + passing audit + full user flow | 23-25 |

### Modifiers

| Condition | Modifier |
|-----------|----------|
| Demo URL is live and publicly accessible | +2 |
| Core value prop complete (not missing critical feature) | +2 |
| Smart contract code is public and readable | +1 |
| Critical bugs known but unresolved | -3 |
| Demo works but requires manual setup help | -2 |

---

## Dimension 3: Traction (20 points)

### Traction Ladder

| Signal | Score Range |
|--------|------------|
| No external usage | 0-3 |
| Team-only usage, or <10 external users | 4-6 |
| 10-99 real external users or any protocol revenue | 7-10 |
| 100-499 MAU or $10k-$99k TVL | 11-14 |
| 500-2499 MAU or $100k-$999k TVL | 15-17 |
| 2500+ MAU or $1M+ TVL or $10k+ monthly revenue | 18-20 |

### Traction Quality Multiplier

| Quality | Multiplier |
|---------|-----------|
| On-chain verifiable (can be checked independently) | 1.0x |
| Screenshot + date (plausible, not independently verified) | 0.8x |
| Self-reported only, no evidence | 0.5x |

Apply multiplier to the traction ladder score.

---

## Dimension 4: Community (15 points)

### Community Score Matrix

| Channel | Signal | Points |
|---------|--------|--------|
| Discord | >500 members, active daily | 5 |
| Discord | 100-500 members, some activity | 3 |
| Discord | <100 members or inactive | 1 |
| Twitter/X | >2k followers + engagement | 4 |
| Twitter/X | 500-2k followers | 2 |
| Twitter/X | <500 followers | 1 |
| Superteam presence | Active in regional channels | 3 |
| Superteam presence | Aware but not active | 1 |
| Solana event | Presented at meetup/hackathon | 2 |
| Open source | Contributors who are not team | 1 |

### Cap: 15 points maximum.

---

## Dimension 5: Documentation (15 points)

### Documentation Score Matrix

| Asset | Points |
|-------|--------|
| Public README with working quickstart | 4 |
| Mainnet program ID listed publicly | 3 |
| Technical architecture or design doc | 2 |
| API or SDK documentation | 2 |
| Audit report (any — self or third-party) | 2 |
| Video demo or tutorial | 1 |
| Changelog or public roadmap | 1 |

### Cap: 15 points maximum.

---

## Score Computation

```
Raw Score = Team Quality + Product Maturity + Traction + Community + Documentation
Final Score = min(100, max(0, Raw Score))
```

---

## Interpretation Table

| Score | Band | Status | Recommended action |
|-------|------|--------|--------------------|
| 0-25 | Pre-Seed | Build | No funding path open |
| 26-40 | Pre-Seed | Build | Hackathon prep only |
| 41-50 | Hackathon | First steps | Superteam Earn bounties |
| 51-60 | Hackathon | Building | Hackathons + small grants |
| 61-68 | Grant | Grant-ready | Apply to Superteam + ecosystem grants |
| 69-75 | Grant | Grant-competitive | Apply to Foundation grants |
| 76-83 | Accelerator | Accelerator-ready | Colosseum, Encode cohort |
| 84-90 | Accelerator | Strong candidate | Alliance DAO |
| 91-95 | Investor | Angel conversations | Ecosystem angels first |
| 96-100 | Investor | VC-ready | Multicoin, Placeholder, a16z crypto |
