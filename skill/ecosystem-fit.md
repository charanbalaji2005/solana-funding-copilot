# Ecosystem Fit

**Purpose:** Diagnose how well a project fits the Solana ecosystem specifically — and explain why that matters for funding. A project that cannot answer "why Solana" will fail grant and accelerator applications regardless of quality. Framework in [frameworks/ecosystem-fit-framework.md](../frameworks/ecosystem-fit-framework.md).

---

## The Solana Fit Test

Run these 5 questions in order. Failure on any of them is a red flag for grant reviewers.

### Question 1: The Removal Test
"What gets worse if we remove Solana and replace it with Ethereum or Base?"

**Strong answers (pass):**
- "We use sub-second finality for real-time gaming state. Ethereum's 12-second block time breaks the UX."
- "We process 50,000 micro-transactions per hour for IoT sensors. L1 Ethereum fees would cost $500k/month."
- "We compose with Jupiter, Kamino, and Drift in a single transaction. That atomicity is impossible cross-chain."
- "Our entire user base is already on Solana. Migration cost exceeds rebuild cost."

**Weak answers (fail):**
- "Solana has lower fees." — True but not differentiating. Polygon, Base, and Arbitrum also have low fees.
- "Solana is faster." — True but not sufficient. Why does YOUR product need that specific speed?
- "We like Solana." — Not an answer. Not a grant rationale. Not an investor rationale.
- "Solana is growing." — A chain-agnostic trend observation, not an ecosystem fit argument.

### Question 2: The Protocol Composability Test
"Which Solana protocols do you compose with, and why do those specific compositions matter?"

**Strong answers:**
- Names specific protocols (Jupiter, Kamino, Drift, Marinade, Metaplex, Tensor, Squads, Pyth)
- Explains the atomic transaction benefit — why calling 3 protocols in one transaction matters
- Has already integrated (testnet or mainnet) rather than planning to integrate

**Weak answers:**
- "We'll integrate with major DeFi protocols." — Which ones? In what order?
- "We can use Jupiter for swaps." — Everyone can. Why is it core to your value prop?

### Question 3: The User Base Test
"Are your target users already on Solana, or would they need to migrate from another chain or from Web2?"

**Strong answers:**
- Users are existing Solana wallet holders (Phantom, Backpack, Solflare)
- Distribution through existing Solana communities (Superteam, Magic Eden, Tensor)
- Integration with Solana Mobile (Seeker, Chapter 2)

**Neutral answers (not disqualifying, but weaker):**
- Users are new to crypto — valid for consumer plays, but requires more ecosystem benefit explanation

**Weak answers:**
- Users are Ethereum users who need to bridge — valid only if your cross-chain story is the value prop

### Question 4: The Infrastructure Leverage Test
"Which Solana-specific infrastructure gives you an unfair advantage?"

**Technical advantages specific to Solana:**
- Sealevel parallel execution (multiple programs in one block)
- Gulf Stream (mempool-less, fast confirmation)
- Turbine block propagation (large blocks efficiently)
- Token-2022 extensions (transfer hooks, confidential transfers, interest-bearing)
- Compressed NFTs (cNFTs) via ZK compression — 1000x cheaper than standard NFTs
- Anchor program composability — shared IDL standards across ecosystem
- Squads multisig — programmable multi-signature native to Solana programs

### Question 5: The Ecosystem Benefit Test
"If your project succeeds, who else in the Solana ecosystem benefits?"

**Strong answers:**
- "Every protocol that wants to offer X will be able to build on our primitive."
- "We route volume through Jupiter, increasing fees for LPs."
- "Our open-source SDK will be used by 50+ projects building in our vertical."
- "We onboard new users to Solana who then use 5+ other protocols."

**Weak answers:**
- "We benefit." — Grants are not for the applicant alone.
- "The ecosystem grows." — Vague.

---

## Ecosystem Fit Score

Score each of the 5 tests (0-2 each, max 10):

```
2 = Strong answer with specific technical or network evidence
1 = Partial answer, directionally correct but vague
0 = Weak answer or no answer
```

**Score 9-10:** Excellent ecosystem fit. Strong grant rationale. Lead with this in applications.
**Score 6-8:** Good fit, but specific gaps that reviewers will probe. Address them before applying.
**Score 4-5:** Marginal fit. Grants will ask follow-up questions. Risk of rejection.
**Score 0-3:** Insufficient ecosystem fit for grant applications. Rebuild the ecosystem rationale first.

---

## Ecosystem Fit Output Format

```
ECOSYSTEM FIT ASSESSMENT

Score: [X]/10

Test Results:
  Removal Test:        [PASS/FAIL/PARTIAL] — [one sentence]
  Composability Test:  [PASS/FAIL/PARTIAL] — [one sentence]
  User Base Test:      [PASS/FAIL/PARTIAL] — [one sentence]
  Infrastructure Test: [PASS/FAIL/PARTIAL] — [one sentence]
  Ecosystem Benefit:   [PASS/FAIL/PARTIAL] — [one sentence]

Strongest argument: [the best ecosystem fit reason this project has]
Weakest argument:   [the gap that reviewers will challenge]

Recommended statement for grant applications:
"[2-3 sentence ecosystem fit paragraph, ready to paste into applications]"
```
