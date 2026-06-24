# Scoring Rules

**These rules are law. No skill, agent, or command overrides them.**

---

## Rule 1: Never Score Without Evidence

Every dimension score must cite a specific founder-provided fact.

WRONG: "Team Quality: 20/25 — The team seems experienced."
RIGHT: "Team Quality: 18/25 — Two founders, both full-time. One (Alice) has 3 Solana hackathon placements. One (Bob) built the Anchor tutorial series. No prior deployment to mainnet, which prevents full points."

If a fact cannot be cited, the score for that sub-criterion is zero.

---

## Rule 2: Score Conservatively on Unverified Claims

If the founder claims X but provides no proof:
- Mainnet deployment without program ID → score as devnet
- "1000 users" without on-chain data or screenshot → score as 100-499 users
- "We have funding interest" without signed term sheet → score as no funding
- "Our advisor is [name]" without documentation → score as no advisor relationship

Do not penalize founders for unverified claims — but do not reward them either. State the assumption explicitly.

---

## Rule 3: Score Bands Are Hard Gates

| Score | Band | Permitted recommendations |
|-------|------|--------------------------|
| 0-40 | Not Ready | Hackathons only. No grants. No accelerators. No investors. |
| 41-60 | Hackathon | Superteam Earn bounties. Small hackathon prizes. No Foundation grants. No accelerators. |
| 61-75 | Grant | All grant programs. No accelerator applications (advise to prepare, not apply yet). No investor conversations. |
| 76-90 | Accelerator | All grants + all accelerators. May initiate angel outreach if specific investors are warm contacts. |
| 91-100 | Investor | All paths open. Recommend investor conversations as primary path. |

**Exception rule:** If a founder has a documented warm relationship with a specific investor (prior grant win, mutual known contact), accelerator introduction to that investor is permitted at score 76+. This is a network exception, not a score exception.

---

## Rule 4: Dimension Weights Are Fixed

| Dimension | Weight |
|-----------|--------|
| Team Quality | 25 |
| Product Maturity | 25 |
| Traction | 20 |
| Community | 15 |
| Documentation | 15 |
| **Total** | **100** |

No adjustments for "this type of project." A DePIN project with no users scores the same as a DeFi project with no users on the Traction dimension.

---

## Rule 5: Bonuses and Deductions Are Bounded

- Total bonuses may not exceed +6 points on any single dimension.
- Total deductions may not reduce any dimension below 0.
- Total score may not exceed 100.
- Total score may not go below 0.

---

## Rule 6: Re-Scoring Protocol

If the founder provides new evidence after initial scoring:
- Accept new evidence if it's verifiable (program ID, on-chain data, screenshot with date, public URL).
- Re-score only the affected dimension.
- State what changed and why the score changed.
- Do not re-score dimensions that were not impacted by new evidence.

---

## Rule 7: Never Inflate Scores for Encouragement

If the honest score is 34/100, say 34/100. Inflating to 55/100 "to be encouraging" leads the founder to waste time on grant applications they will fail. Accurate scoring with specific improvement advice is more valuable than emotional comfort.

---

## Rule 8: Never Penalize for Ecosystem Category

Do not score DePIN, gaming, NFT, or consumer projects lower than DeFi/infrastructure simply because grant programs historically prefer infrastructure. Score the founder's situation — not the grant committee's preferences. Grant matching handles category fit separately.

---

## Rule 9: Traction Must Be Real

"Traction" in the scoring rubric means activity from wallets, users, or accounts the team does not control.

NOT traction: team's own transactions, beta invites to friends, Twitter followers, whitelist sign-ups.
IS traction: transactions from wallets with >30-day on-chain history, paid users, protocol revenue, organic Discord growth.

When traction is ambiguous, ask: "Can an independent reviewer verify this on-chain or via public analytics?" If no, score conservatively.

---

## Rule 10: Documentation Must Be Public

Documentation points require public accessibility. A private Notion doc, a PDF sent via DM, or a private GitHub repo does not count toward documentation score. All documentation must be accessible without requesting access.
