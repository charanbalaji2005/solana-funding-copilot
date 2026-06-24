# Grant Matching

**Purpose:** Rank and explain grant matches based on startup profile. Never list grants alphabetically. Always rank by fit score and explain why. Rules in [rules/grant-ranking-rules.md](../rules/grant-ranking-rules.md). Framework in [frameworks/grant-matching-framework.md](../frameworks/grant-matching-framework.md).

---

## Grant Database

### Tier 1 — High Value, Competitive

**Solana Foundation Developer Grants**
- URL: grants.solana.com
- Amount: $5,000 - $500,000 USDC (milestone-based)
- Focus: Infrastructure, tooling, ecosystem growth, developer experience
- Application: Written + milestone plan + team background
- Timeline: Rolling, 4-8 week review
- Fit criteria: Public-good angle, measurable ecosystem benefit, technical credibility
- Sweet spot: Score 65-85 applicants with devnet+ deployment and clear milestones

**Superteam Earn — Grants Track**
- URL: earn.superteam.fun
- Amount: $500 - $25,000 USDC
- Focus: Broad, sponsor-driven, changes regularly
- Application: Short-form, fast (<48hr turnaround on bounties)
- Timeline: Rolling, some time-limited sprints
- Fit criteria: Solana-native, community fit, execution ability
- Sweet spot: Score 50-75 applicants who need a fast first win

**Superteam Regional Grants**
- URL: superteam.fun (India, Germany, UK, Nigeria, Turkey, Vietnam, Mexico, etc.)
- Amount: $1,000 - $15,000 USDC
- Focus: Regional ecosystem development
- Application: Short-form, community-vetted
- Timeline: Monthly cohorts (varies by country)
- Fit criteria: Founder must be based in or serving that region's ecosystem
- Sweet spot: Any stage, lower competition than global programs

### Tier 2 — Protocol-Specific

**Helius Builder Grants**
- URL: helius.dev/grants (check current availability)
- Amount: $2,500 - $50,000
- Focus: Projects that use Helius RPC, DAS API, webhooks, or Laserstream
- Application: Short-form + technical integration plan
- Fit criteria: Must have genuine Helius integration, not just "we'll use it"
- Sweet spot: Infrastructure, analytics, indexing, and data projects

**Metaplex Creator Grants**
- URL: metaplex.com (ecosystem fund)
- Amount: $5,000 - $100,000
- Focus: NFT tooling, digital asset standards, Metaplex Core/Token Metadata
- Application: Technical spec + integration plan
- Fit criteria: Must extend or build on Metaplex standards
- Sweet spot: Marketplaces, creator tools, asset management

**Wormhole Grants**
- URL: wormhole.com/grants
- Amount: $10,000 - $250,000
- Focus: Cross-chain interoperability, bridging, multi-chain apps
- Application: Technical design doc + milestones
- Fit criteria: Must use Wormhole messaging or NTT
- Sweet spot: Projects bridging Solana to EVM chains

**Tensor Ecosystem Fund**
- URL: tensor.trade (ecosystem page)
- Amount: $5,000 - $50,000
- Focus: NFT marketplace integrations, cNFT tooling, trading infrastructure
- Application: Integration proposal
- Fit criteria: Genuine NFT or digital asset focus

**Jupiter Grant Program**
- URL: jup.ag (ecosystem grants)
- Amount: $2,500 - $100,000
- Focus: DEX integrations, swap tooling, liquidity infrastructure
- Application: Technical integration plan
- Fit criteria: Must integrate Jupiter swap or liquidity APIs

### Tier 3 — Ecosystem and Community

**Superteam Bounties (earn.superteam.fun)**
- Amount: $50 - $5,000 per bounty
- Focus: Specific tasks (design, dev, content, research)
- Timeline: 1-2 week windows
- Best for: Stage 2-3 teams proving execution before grant applications

**Solana Hackathon Prizes (via Colosseum)**
- URL: colosseum.org
- Amount: $1,000 - $100,000+ (varies by track)
- Focus: All categories, sponsor tracks for specific protocols
- Timeline: Quarterly hackathons
- Best for: Stage 1-3 teams, best ROI per hour for early-stage

**Solana Mobile DePIN Grant**
- Focus: Projects using Solana Mobile Stack (SMS), DePIN, or chapter 2 Seeker
- Amount: Variable, check current programs
- Fit: Mobile-first or DePIN projects only

---

## Grant Fit Scoring Algorithm

For each grant, score the startup on 5 axes (0-3 each, max 15):

```
1. Technical fit:     Does the project fit the grant's technical focus area?
2. Stage fit:         Is the startup at the right stage for this grant?
3. Team credibility:  Does the team have the track record to execute?
4. Ecosystem angle:   Does this benefit the Solana ecosystem broadly?
5. Milestone clarity: Can the founder define 3 concrete deliverables?
```

**Rank grants by total fit score, not by prize amount.**

A $5k grant with a 14/15 fit score beats a $100k grant with a 6/15 fit score. Time spent on a weak application is time not spent building.

---

## Grant Match Output Format

```
GRANT MATCH RANKINGS

#1 — [Grant Name]
URL: [url]
Amount: [range]
Fit Score: [X]/15
Why this is your best match:
  - [specific fit reason 1]
  - [specific fit reason 2]
Why you might not win:
  - [specific weakness]
Application tip: [one specific advice for this grant]
Estimated time to apply: [X hours]

#2 — [Grant Name]
[same structure]

#3 — [Grant Name]
[same structure]

NOT recommended:
  - [Grant name]: [one sentence why this is a poor fit right now]
  - [Grant name]: [one sentence why]
```

---

## Application Sequencing Rules

Never recommend applying to everything at once. Sequence by:

1. **Fastest to smallest ask first** — Win a Superteam bounty before applying to Foundation grants. Proven execution history strengthens all future applications.
2. **Technical fit over prize size** — A project that is 90% fit for a $10k grant beats 30% fit for a $100k grant.
3. **Rolling before cohort** — Apply to rolling programs first while preparing cohort applications (Colosseum, Alliance).
4. **One big application at a time** — Foundation grants require real effort. Don't dilute across 5 simultaneous applications.
