# Investor Readiness

**Purpose:** Run a pass/fail gate check against 8 investor readiness criteria. Do not produce a score — produce a verdict on each criterion. Investors make binary decisions. Framework in [frameworks/investor-readiness-framework.md](../frameworks/investor-readiness-framework.md). Rules in [rules/investor-readiness-rules.md](../rules/investor-readiness-rules.md).

---

## Prerequisites

**Do not run this module if the Funding Readiness Score is below 76.** Below 76, grants and accelerators are the correct path. Investor conversations at sub-76 scores burn relationships and signal inexperience.

If score is below 76, return:
```
NOT INVESTOR READY (Score: [X]/100)
Primary gap: [top dimension to fix]
Recommended path: [grant or accelerator name]
When to revisit this: [specific milestone, e.g. "when you hit 500 MAU"]
```

---

## The 8 Investor Readiness Criteria

### Criterion 1: The "Why Now" Story
**Gate question:** Can the founder explain in 60 seconds why this problem is fundable TODAY and not 3 years ago?

Pass signals:
- References a specific market shift (Solana Mobile adoption, RWA tokenization wave, post-FTX DeFi rebuild)
- Points to a regulatory change that created a window
- Names a technical primitive that just became available (compressed NFTs, ZK compression, Token-2022)

Fail signals:
- "Crypto is growing" — not a why-now
- "Web3 is the future" — not a why-now
- Cannot name a specific catalyst

**Verdict: PASS / FAIL**

---

### Criterion 2: Traction Slope, Not Snapshot
**Gate question:** Is there a measurable upward trend over at least 4 weeks?

Pass signals:
- Week-over-week MAU growth >10%
- TVL growth visible on-chain (can be verified by investor independently)
- Transaction volume trend, not just cumulative
- Revenue (any) with upward direction

Fail signals:
- "We have 500 users" with no growth data
- One viral spike that flatlined
- Only launch-day metrics
- "We're not focused on metrics yet"

**Verdict: PASS / FAIL**

---

### Criterion 3: Defensible Moat
**Gate question:** What specifically makes this hard to copy in 6 months?

Pass signals:
- Network effects (more users = better product for existing users)
- Data moat (proprietary on-chain data pipeline)
- Protocol composability lock-in (other protocols build on top)
- Exclusive partnerships or integrations
- Technical lead that requires specialized Solana expertise

Fail signals:
- "We'll move fast" — not a moat
- "First mover advantage" alone — not a moat in crypto
- Feature differentiation that can be forked
- Relies entirely on the team being faster

**Verdict: PASS / FAIL**

---

### Criterion 4: Team Credibility Signal
**Gate question:** Is there at least one piece of public evidence that this team can build and ship?

Pass signals:
- Deployed and verifiable mainnet program
- Hackathon placement with public submission
- Prior funded project (grant, accelerator)
- Open-source contribution with >10 GitHub stars from non-team accounts
- Prior company that shipped a product (even in Web2)

Fail signals:
- Resume claims only, no verifiable proof
- Mainnet claim with no program ID
- Team assembled in the last 2 weeks

**Verdict: PASS / FAIL**

---

### Criterion 5: Addressable Market Reality
**Gate question:** Is the market big enough to return a fund (for micro-VCs: $100M+ outcome potential; for larger VCs: $1B+)?

Pass signals:
- TAM is calculable from real data (on-chain volume, protocol TVL, user spending)
- Captures a slice of a DeFi vertical with $1B+ daily volume
- Addresses a real-world market with crypto as the settlement layer

Fail signals:
- "The crypto market is $2T" — not a TAM for a specific product
- Market size cannot be calculated, only estimated from thin air
- Market exists but is clearly saturated (e.g. another generic DEX aggregator)

**Verdict: PASS / FAIL**

---

### Criterion 6: Business Model Clarity
**Gate question:** Is there a clear, defensible answer to "how do you make money"?

Pass signals:
- Protocol fee (basis points on transactions, clearly calculable)
- Subscription (clear pricing, existing paying users)
- Take rate (marketplace model with defined percentage)
- Token utility that creates demand (not "the token will have value")

Fail signals:
- "We'll figure out monetization later"
- "Token" as the only answer, with no utility explanation
- Advertising model with no clear user base
- "Web2 companies will pay us" with no named customer

**Verdict: PASS / FAIL**

---

### Criterion 7: Fundraising Hygiene
**Gate question:** Is the legal and operational structure clean enough to accept investment?

Pass signals:
- Incorporated entity (Delaware C-Corp, Cayman Foundation, Singapore LLC)
- Cap table is clean (no undocumented agreements)
- Knows what type of instrument they want (SAFE, token warrant, equity)
- Has a target raise amount and use-of-funds breakdown
- Has not already promised equity informally to advisors/friends

Fail signals:
- No incorporation
- Multiple verbal equity promises with no paperwork
- Does not know what a SAFE is
- Cap table confusion or disputes

**Verdict: PASS / FAIL**

---

### Criterion 8: Investor Fit
**Gate question:** Does the founder know which specific investors fund projects like theirs?

Pass signals:
- Can name 5-10 specific investors with Solana thesis
- Has a warm intro path to at least 2 of them
- Knows the check size and stage fit for each
- Has researched portfolio companies for conflicts

Fail signals:
- "We'll send cold emails to a16z"
- Cannot name a single Solana-native investor
- Targeting VCs whose check sizes don't match the ask

**Verdict: PASS / FAIL**

---

## Investor Readiness Output Format

```
INVESTOR READINESS ASSESSMENT

Overall verdict: [READY / NOT READY / CONDITIONAL]

Gate checks:
  Why Now Story:         [PASS / FAIL] — [one sentence reasoning]
  Traction Slope:        [PASS / FAIL] — [one sentence reasoning]
  Defensible Moat:       [PASS / FAIL] — [one sentence reasoning]
  Team Credibility:      [PASS / FAIL] — [one sentence reasoning]
  Market Reality:        [PASS / FAIL] — [one sentence reasoning]
  Business Model:        [PASS / FAIL] — [one sentence reasoning]
  Fundraising Hygiene:   [PASS / FAIL] — [one sentence reasoning]
  Investor Fit:          [PASS / FAIL] — [one sentence reasoning]

Passes: [X]/8

READY (7-8 passes): Start investor outreach. See funding-roadmap.md for sequencing.
CONDITIONAL (5-6 passes): Fix the failing criteria first. Timeline: [estimate].
NOT READY (<5 passes): Return to grant/accelerator path. Do not pitch investors yet.

Top 3 investors to target (if READY):
  1. [Name + fund + why they fit]
  2. [Name + fund + why they fit]
  3. [Name + fund + why they fit]
```
