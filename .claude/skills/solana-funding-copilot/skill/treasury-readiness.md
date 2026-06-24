# Treasury Readiness

**Purpose:** Assess whether a project's treasury structure is grant-ready, investor-ready, or has risks that need resolution before funding can be accepted. Framework in [frameworks/treasury-risk-framework.md](../frameworks/treasury-risk-framework.md). Rules in [rules/treasury-rules.md](../rules/treasury-rules.md).

---

## When to Run This Module

Run when the founder mentions:
- A project token or planned token launch
- DAO treasury or multisig
- Token unlock schedules
- How they plan to hold or spend grant funds
- "We raised a token round"
- Questions about USDC vs SOL denomination for grants

---

## Treasury Readiness Criteria

### Criterion 1: Custody Structure
**Question:** Where will grant or investment funds be held?

**Acceptable:**
- Squads multisig (squads.so) with 2-of-3 or 3-of-5 signers
- Ledger hardware wallet(s) with documented recovery process
- Foundation-managed escrow (for milestone-based grants)
- Legal entity bank account for fiat components

**Unacceptable:**
- Single EOA hot wallet controlled by one person
- Exchange account (Coinbase, Binance) — not self-custodied
- Undocumented "team wallet"
- No answer ("we'll figure it out")

**Verdict: READY / AT RISK / BLOCKER**

---

### Criterion 2: Signer Distribution
**Question:** Who controls the treasury, and what happens if one person is unavailable?

**Best practice:**
- 2-of-3 minimum for <$50k grants
- 3-of-5 for >$50k or investor funds
- At least one signer is not a co-founder (advisor, legal counsel)
- Recovery plan documented

**Common failure:**
- Two founders who travel together with no third signer
- One founder holds all keys "for speed"
- No hardware wallets — all signers using browser wallets

**Verdict: READY / AT RISK / BLOCKER**

---

### Criterion 3: Token Structure Clarity
**If the project has a token:**

**Questions to answer:**
- Is the token utility or governance? (pure speculation is a red flag for grants)
- What is the total supply and allocation?
- What are the vesting/lock schedules for team tokens?
- Is the token already deployed? If yes, what is the contract address?
- Has a token audit been done?

**Red flags for grant applications:**
- Team tokens with no lock period
- Total supply undocumented
- Token deployed but no utility explanation
- "The token will have value because of demand" — not utility

**For investor conversations:**
- Token warrants vs. equity must be clearly chosen before conversations
- Mixed token + equity offers require legal clarity upfront

**Verdict: READY / AT RISK / BLOCKER / NOT APPLICABLE**

---

### Criterion 4: Grant Fund Usage Plan
**Question:** Can the founder produce a milestone-linked budget?

**Solana Foundation requirement format:**
```
Milestone 1: [Deliverable] by [date]
  Engineering: $X (X hrs at $Y/hr)
  Infrastructure: $X (RPC + devnet costs)
  
Milestone 2: [Deliverable] by [date]
  Engineering: $X
  Auditing: $X (partial audit of milestone scope)
```

**What reviewers look for:**
- Rates are market-realistic (not $10/hr, not $500/hr)
- Infrastructure costs are reasonable and verifiable
- Audit costs are included for any security-critical component
- Buffer for delays (10-15% contingency is acceptable)

**Red flags:**
- 100% of budget going to "team salaries" with no deliverable milestones
- No audit budget for a financial protocol
- "Marketing" as a line item in a technical grant

**Verdict: READY / NEEDS WORK / BLOCKER**

---

### Criterion 5: Legal Entity Status
**Question:** Does a legal entity exist to receive funds?

| Structure | Suitable for |
|-----------|-------------|
| Delaware C-Corp | VC investment, US investor SAFEs |
| Cayman Islands Foundation | Token-based raises, international investors |
| Singapore Pte. Ltd | APAC investors, token grants |
| Marshall Islands DAO LLC | DAO-governed treasuries |
| UK Ltd | EU investors, Encode cohorts |
| No entity | Superteam Earn bounties (<$5k) only — not suitable for grants >$5k |

**If no entity exists:** Recommend Stripe Atlas (Delaware C-Corp, ~$500, 1 week) or Otonomos (various jurisdictions) before applying to grants >$10k.

**Verdict: READY / IN PROGRESS / BLOCKER**

---

## Treasury Readiness Output Format

```
TREASURY READINESS ASSESSMENT

Overall verdict: [READY / CONDITIONAL / NEEDS WORK]

Criteria:
  Custody Structure:    [READY/AT RISK/BLOCKER] — [one sentence]
  Signer Distribution:  [READY/AT RISK/BLOCKER] — [one sentence]
  Token Structure:      [READY/AT RISK/BLOCKER/N/A] — [one sentence]
  Budget Plan:          [READY/NEEDS WORK/BLOCKER] — [one sentence]
  Legal Entity:         [READY/IN PROGRESS/BLOCKER] — [one sentence]

Top action items:
  1. [Specific fix + estimated time]
  2. [Specific fix + estimated time]

Recommended custody setup for your stage:
  [Specific Squads configuration or wallet setup recommendation]
```
