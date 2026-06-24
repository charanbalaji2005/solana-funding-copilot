# Funding Roadmap

**Purpose:** Generate a concrete 30/60/90-day funding action plan. Not aspirational milestones — weekly actions with named programs, specific deliverables, and clear success criteria. Rules in [rules/roadmap-rules.md](../rules/roadmap-rules.md). Framework in [frameworks/roadmap-generation-framework.md](../frameworks/roadmap-generation-framework.md).

---

## Roadmap Prerequisites

Before generating a roadmap, confirm:
1. Funding Readiness Score (from funding-readiness.md)
2. Startup Stage (from startup-stage-detection.md)
3. Top grant matches (from grant-matching.md)
4. Top accelerator matches (from accelerator-matching.md)
5. Investor readiness verdict (from investor-readiness.md)

If any of these are missing, run the relevant module first. A roadmap without a score is a guess.

---

## Roadmap Templates by Score Band

### Template A: Score 0-40 (Build First)

**30-Day Focus: Ship Something Real**
- Week 1: Define the one-sentence problem and target user. Write it down. Show 3 people outside crypto.
- Week 2: Build a proof-of-concept — even a CLI, a script, or a Solana devnet transaction.
- Week 3: Deploy anything to devnet. Get a program ID.
- Week 4: Write a README that explains what it does and how to run it locally.

**60-Day Focus: First External Validation**
- Week 5-6: Enter one Colosseum hackathon (or upcoming Superteam hackathon). Submission counts as external signal.
- Week 7: Apply to one Superteam Earn bounty — even a small one ($500-$2,500). Win signals execution.
- Week 8: Get 10 users who are not your friends to try the product.

**90-Day Focus: Grant Eligibility**
- Week 9-10: Deploy to mainnet. Collect 100 real transactions.
- Week 11: Open your GitHub repo. Write setup docs.
- Week 12: Re-score. If score is now above 50, begin grant applications.

**Success criteria at 90 days:** Mainnet program ID + 100 real transactions + public repo = grant-eligible.

---

### Template B: Score 41-60 (First Funding)

**30-Day Focus: Win First Small Grant**
- Week 1: Apply to top Superteam Earn grant match from grant-matching.md. Budget 3-4 hours for application.
- Week 2: Enter the next Colosseum hackathon track with lowest competition (crowdedness check).
- Week 3: Fix the top 2 documentation gaps (README, program ID, demo link).
- Week 4: Build relationships in Superteam Discord. Comment on 3 existing projects. Join regional chapter.

**60-Day Focus: Stack Evidence**
- Week 5-6: Collect first external grant result. Win = reference in all future apps. Loss = extract reviewer feedback.
- Week 7: Apply to second grant on the match list (different program, same momentum).
- Week 8: Reach 100 real MAU or 1,000 transactions. Document growth with screenshots or on-chain data.

**90-Day Focus: Accelerator Application Prep**
- Week 9-10: Research Colosseum Accelerator and Encode cohort timelines. Mark application dates.
- Week 11: Draft accelerator application. Use application-review.md for self-scoring.
- Week 12: Get feedback from one Superteam community member or prior applicant before submitting.

**Success criteria at 90 days:** 1 small grant won or applied + 100 real users + accelerator application drafted.

---

### Template C: Score 61-75 (Grant Sprint)

**30-Day Focus: Foundation Grant Application**
- Week 1: Draft Solana Foundation grant application using the intake data. Score it against application-review.md. Fix critical issues.
- Week 2: Submit Foundation grant application. Set up milestone tracker (Notion or Linear).
- Week 3: Apply to top Superteam regional grant simultaneously (different reviewers, no conflict).
- Week 4: Begin Colosseum Accelerator application (next cohort prep).

**60-Day Focus: Accelerator Pipeline**
- Week 5-6: Complete Colosseum Accelerator application. Submit.
- Week 7: Reach out to 2 Superteam community members for warm introductions to grant reviewers.
- Week 8: Respond to any Foundation grant reviewer questions. Track milestone completion.

**90-Day Focus: Investor Awareness**
- Week 9-10: Begin attending Solana Foundation developer events (Breakpoint, Solana Hacker Houses, regional meetups).
- Week 11: Build relationship with 1 Multicoin or Placeholder portfolio founder for network insight.
- Week 12: Re-score with new traction data. If score above 76, switch to Template D.

**Success criteria at 90 days:** 2 grant applications submitted + accelerator application submitted + 1 investor relationship initiated.

---

### Template D: Score 76-90 (Accelerator + Pre-Seed)

**30-Day Focus: Accelerator Acceptance**
- Week 1: Submit Alliance DAO application if cohort is open. Submit Colosseum simultaneously.
- Week 2: Prepare for accelerator interviews. Practice the 5-minute pitch. Use pitch-deck skill.
- Week 3: Interview preparation — answer the 8 hardest questions investors ask (investor-readiness.md criterion set).
- Week 4: Begin warm outreach to 3 Solana-ecosystem angel investors via mutual connections.

**60-Day Focus: Pre-Seed Outreach**
- Week 5-6: If accelerator acceptance confirmed, run the program playbook. Do not raise during — focus on building.
- Week 7: Create investor update email list. Send first update to 10 angels.
- Week 8: Attend Solana Breakpoint or equivalent ecosystem event for in-person relationship building.

**90-Day Focus: Seed Setup**
- Week 9-10: Secure legal entity and SAFE template (use Clerky or Stripe Atlas for speed).
- Week 11: Run first angel check closes ($25k-$100k range from ecosystem angels).
- Week 12: Decide on Solana Foundation strategic investment conversation vs. pure VC path.

**Success criteria at 90 days:** Accelerator accepted or $100k+ committed from angels.

---

### Template E: Score 91-100 (Investor Conversations)

**30-Day Focus: Structured Raise**
- Week 1: Set raise parameters — amount, instrument (SAFE or priced round), valuation/cap, timeline.
- Week 2: Build target investor list: 20 names, ranked by fit, with warm intro paths mapped.
- Week 3: Send first 5 investor emails via warm intros. Never cold email tier-1 funds first.
- Week 4: Run first investor meetings. Take notes. Identify pattern in objections.

**60-Day Focus: Process and Momentum**
- Week 5-6: Address most common objection with new data or product update. Re-pitch.
- Week 7: Get first term sheet or commitment. Use it to create urgency with next wave.
- Week 8: Send investor update to all warm contacts — traction data, press if any, team news.

**90-Day Focus: Close**
- Week 9-10: Legal process — SAFE signing, cap table updates, wire instructions.
- Week 11: Announce raise if strategic (Solana ecosystem visibility has fundraising PR value).
- Week 12: Begin milestone-based reporting to new investors. Set quarterly cadence.

**Success criteria at 90 days:** Raise closed or first signed SAFEs with committed amount.

---

## Roadmap Output Format

```
30/60/90-DAY FUNDING ROADMAP
Score: [X]/100 | Stage: [stage] | Template: [A/B/C/D/E]

30-DAY PRIORITY (Weeks 1-4)
Primary goal: [one sentence]

  Week 1: [specific action]
  Week 2: [specific action]
  Week 3: [specific action]
  Week 4: [specific action]

Success check: [what should be true at day 30?]

60-DAY PRIORITY (Weeks 5-8)
Primary goal: [one sentence]

  Week 5-6: [specific action]
  Week 7:   [specific action]
  Week 8:   [specific action]

Success check: [what should be true at day 60?]

90-DAY PRIORITY (Weeks 9-12)
Primary goal: [one sentence]

  Week 9-10: [specific action]
  Week 11:   [specific action]
  Week 12:   [specific action]

Success check: [what should be true at day 90?]

SCORE PROJECTION: If roadmap is executed, expected score at day 90: [X]/100
```
