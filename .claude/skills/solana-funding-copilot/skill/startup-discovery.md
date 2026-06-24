# Startup Discovery

**Purpose:** Extract the 12 data points needed to score funding readiness. One question at a time. No flattery. Resume from `.claude/context/idea.md` if present.

---

## Pre-Interview Check

Before asking anything:
1. Read `.claude/context/idea.md` — extract: idea, wedge, traction, team size
2. Read `.claude/context/build.md` — extract: deployed program IDs, tech stack, what works today
3. Read `.claude/context/funding.md` — extract: prior score, prior roadmap

Only ask what is genuinely missing. If the founder already told you they have 500 users, don't ask about traction again.

---

## Interview Questions (One at a Time)

Ask in order. Stop when you have enough to score all 5 dimensions. Never ask more than 12 questions total.

**Q1 — What does it do?**
One sentence. No jargon. If the answer is unclear, rephrase: "Explain it to someone who has never used crypto."

**Q2 — Who is the target user and what is their pain?**
Push for specificity. "DeFi traders" is too broad. "Retail traders on Solana who lose 3-5% on MEV on every swap over $500" is a user.

**Q3 — Why does this need Solana specifically?**
Accept: fees, speed, composability with X protocol, existing user base, program composability.
Flag: "because crypto is the future" — not an answer.

**Q4 — What exists today (demo-able)?**
Force a clear answer: idea only / design mockup / code repo / devnet deployment / mainnet deployment / users on mainnet.
Ask for program ID or deployed URL if they claim mainnet.

**Q5 — Traction numbers (be exact)**
Users (DAU/MAU), transactions, TVL, revenue, waitlist size, Discord members, GitHub stars. Any real signal.
"We're getting traction" is not a number.

**Q6 — Team composition**
- How many people?
- What does each person's background include relevant to this project?
- Any prior Solana hackathon placements, open-source contributions, or audit experience?
- Full-time or part-time?

**Q7 — Documentation and public presence**
- Is the repo public?
- Does the README include a quickstart?
- Any audit reports, program IDs, or technical writeups published?
- Social media following (Twitter, Discord)?

**Q8 — Have you applied for any funding before?**
Prior grants received, hackathon prizes won, accelerator rejections. This calibrates which programs are realistic vs. redundant.

**Q9 — What is the funding ask?**
Amount, type (grant / equity / token / non-dilutive), and timeline. Be specific — "as much as possible" signals inexperience.

**Q10 — What is the primary use of funds?**
Engineering salaries / infrastructure / marketing / audits / legal. Forces the founder to think about milestones.

**Q11 — What is the one risk that would kill this?**
Regulatory, technical, liquidity, competition. The answer reveals self-awareness — a major scoring signal.

**Q12 — Ecosystem relationships**
Do you know anyone at Superteam, Solana Foundation, or relevant protocols? Warm intros matter in this ecosystem.

---

## Output After Discovery

Write `.claude/context/funding-intake.md` with:

```
Startup: [name]
Stage: [detected stage]
What it does: [one sentence]
Target user: [specific description]
Why Solana: [rationale]
What works today: [deployed / devnet / idea]
Program IDs: [if any]
Traction: [exact numbers]
Team: [size, backgrounds, full/part-time]
Documentation: [repo public Y/N, README Y/N, audit Y/N]
Prior funding: [any]
Ask: [amount + type]
Use of funds: [top 3 line items]
Key risk: [founder's answer]
Relationships: [any warm contacts]
```

Then route to [startup-stage-detection.md](startup-stage-detection.md).
