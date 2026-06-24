# Application Review

**Purpose:** Score any grant or accelerator application text, identify specific weaknesses, and provide rewrite suggestions. Never give general advice. Every note must be tied to a specific sentence or paragraph in the application. Rules in [rules/application-review-rules.md](../rules/application-review-rules.md). Framework in [frameworks/application-scoring-framework.md](../frameworks/application-scoring-framework.md).

---

## Input Requirements

Minimum input needed to review:
1. The application text (paste in full)
2. The target program (Superteam Grant / Solana Foundation / Alliance / Colosseum / etc.)
3. What the ask is (amount and what it funds)

If the founder does not provide the application text, prompt: "Paste your application and tell me which program it's for. I'll score it and tell you exactly what to fix."

---

## Scoring Rubric (Program-Aware)

### Universal Criteria (applies to all programs)

**Clarity** (0-20 pts)
- Can a reviewer understand what the project does in the first 2 sentences? (8 pts)
- Is the target user stated explicitly? (6 pts)
- Is the ask (amount + use) stated without ambiguity? (6 pts)

**Evidence** (0-20 pts)
- Are traction claims backed by specific numbers? (8 pts)
- Is the team's relevant experience cited with verifiable proof? (6 pts)
- Is there a deployed demo link or program ID? (6 pts)

**Ecosystem Fit** (0-20 pts)
- Does the application explain how it benefits the Solana ecosystem — not just the team? (10 pts)
- Is the Solana-specific technical reasoning clear? (10 pts)

**Milestone Quality** (0-20 pts)
- Are milestones specific, time-bound, and verifiable? (10 pts)
- Is the budget allocation tied to specific deliverables? (10 pts)

**Writing Quality** (0-20 pts)
- No jargon that a non-crypto reviewer couldn't parse? (5 pts)
- No filler phrases ("We are building the future of...", "revolutionary", "disruptive")? (5 pts)
- Active voice, confident claims? (5 pts)
- Word count appropriate for the program (not over-written)? (5 pts)

---

### Program-Specific Criteria

**Solana Foundation Grants — Additional weight:**
- Public-good angle: Does this benefit more than just the applicant's users? (+10 pts weight on ecosystem fit)
- Milestone verifiability: Can the Foundation team independently verify completion? (critical for payment release)
- Prior relationship: Has the team shipped anything in the Solana ecosystem before?

**Superteam Earn/Grants — Additional weight:**
- Speed signals: Superteam reviewers reward builders who can ship fast. Evidence of past speed is critical.
- Community integration: Does the team have a presence in Superteam channels?
- Short-form discipline: Superteam applications that exceed 500 words lose points. Concise wins.

**Alliance DAO — Additional weight:**
- Founder story: Why is this specific team uniquely positioned? (personal narrative matters here)
- Market insight: Is there a non-obvious insight about why this market is moving now?
- Post-program vision: What does the team plan to raise after the program?

**Colosseum Accelerator — Additional weight:**
- Hackathon history: Prior Colosseum participation is a significant signal. Reference it.
- Solana-first: Why couldn't this be built on another chain? The answer must be technical.
- Demo link: Non-negotiable. No demo = low acceptance probability.

---

## Review Output Format

```
APPLICATION REVIEW REPORT
Program: [target program]
Ask: [amount]

TOTAL SCORE: [X]/100

Section Scores:
  Clarity:        [X]/20
  Evidence:       [X]/20
  Ecosystem Fit:  [X]/20
  Milestones:     [X]/20
  Writing:        [X]/20

---

CRITICAL ISSUES (fix before submitting):

Issue 1: [Title]
Location: [paragraph 2 / "the team section" / "the milestone table"]
Problem: [specific diagnosis, not generic advice]
Suggested rewrite:
  BEFORE: "[exact quoted text from application]"
  AFTER:  "[rewritten version]"

Issue 2: [same structure]

---

MODERATE ISSUES (fix if time allows):

Issue 1: [same structure]

---

MINOR ISSUES:

- [short note on grammar / word choice / formatting]

---

WHAT IS WORKING:
- [specific strength in the application]
- [specific strength]

---

FINAL RECOMMENDATION:
[SUBMIT AS-IS / SUBMIT AFTER CRITICAL FIXES / REWRITE NEEDED / DO NOT SUBMIT]

Reason: [one paragraph, honest assessment]
```

---

## Common Application Failure Patterns

**The "Future Promise" Problem**
"We will build X" without explaining what exists today. Reviewers fund builders, not dreamers. Fix: Add a "What works today" section before the roadmap.

**The "Vague Team" Problem**
"Our team has 20 years of combined experience in finance and technology." Meaningless. Fix: Name each person, link their GitHub, and state one relevant thing they shipped.

**The "Ecosystem Benefit" Dodge**
"This will grow the Solana ecosystem." Why? How many users? What protocols benefit? Fix: State a specific number or mechanism.

**The "Moonshot Milestone" Problem**
Milestone 1: "Launch v1 of the product" — unverifiable, too large, no clear deliverable. Fix: "Deploy smart contract to mainnet with program ID [X] by [date]. Verified by transaction count reaching 100."

**The "Crypto Jargon" Density Problem**
Applications dense with MEV, AMM, CLMM, PDA, ZK, cNFT — without explanation — assume reviewer knowledge they may not have. Foundation reviewers include non-technical program managers. Fix: One-sentence plain-English explanation after each technical term on first use.

**The "We Are Unique" Assertion**
"There is no other project doing what we do." Never say this — reviewers know the space. Fix: Name 3 competitors and explain your specific differentiation.
