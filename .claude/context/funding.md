# Funding Context: SolanaAgentBazaar

## Stage Classification
- **Stage**: Stage 3 — MVP
- **Status**: Deployed on devnet, working demo, early devnet user activity, pre-mainnet.

## Funding Readiness Score
- **Total Score**: 66 / 100
- **Band**: Grant (61-75: Grant-ready)
- **Dimension Breakdown**:
  - Team Quality: 25 / 25
  - Product Maturity: 19 / 25
  - Traction: 8 / 20
  - Community: 8 / 15
  - Documentation: 8 / 15

## Program Recommendations

### Top 3 Grant Matches
1. **Superteam Earn — Grants Track** (Fit: 14/15, Prize: up to $25k)
   - *Rationale*: Native match for Stage 3 teams with a devnet prototype. Proves execution history which is highly valued by Solana Foundation reviewers.
2. **Jupiter Grant Program** (Fit: 12/15, Prize: up to $100k)
   - *Rationale*: High alignment since the marketplace plans to integrate Jupiter Swap API to accept any token for the escrow deposit.
3. **Solana Foundation Developer Grants** (Fit: 11/15, Prize: $5k - $500k milestone-based)
   - *Rationale*: Strong team fit, but mainnet deployment is a prerequisite for a highly competitive submission.

### Top 2 Accelerator Matches
1. **Colosseum Accelerator** (Fit: 15/20, Equity-free)
   - *Rationale*: Best Solana-native accelerator for Stage 3-4 teams that have shipped working code. Relies on building public product momentum.
2. **Encode Club Accelerator** (Fit: 12/20, Non-dilutive)
   - *Rationale*: Good remote/EU-focused entry point for early-stage dApps to get technical mentorship and developer support.

*Note on Alliance DAO: Not recommended at this stage. Alliance requires Stage 4 (early traction on mainnet with 100+ MAU). Keep on radar for post-mainnet scale.*

## Investor Readiness Level
- **Status**: **NOT READY** (Score 66 is below the 76-point investor threshold).
- **Reasoning**: Pre-mainnet status and lack of organic mainnet traction makes VC/angel outreach premature. No week-over-week growth slope is currently documented.

## 30/60/90-Day Funding Roadmap (Template C — Grant Sprint)
*Gen Score: 66/100*

### Month 1: Score-building & First Grant Prep
- **Week 1**:
  - Primary (Score Builder): Set up a Squads multi-signature wallet on devnet and mainnet, and document the addresses in the repository README.
  - Secondary (Admin): Register the legal entity (LLC or similar) necessary for receiving grants >$25k.
- **Week 2**:
  - Primary (Score Builder): Deploy the Agent Registry and Escrow programs to Solana Mainnet, and update the repository README with the mainnet program IDs.
  - Secondary (Application Builder): Draft a 1-page proposal for the Superteam Earn grant program.
- **Week 3**:
  - Primary (Score Builder): Add basic integration tests and publish initial API/SDK documentation in a `/docs/api.md` file.
  - Secondary (Relationship Builder): Join the Superteam Discord, introduce the project, and share the mainnet program deployment details.
- **Week 4**:
  - Primary (Application Builder): Submit the Superteam Earn grant application for up to $25k.
  - **Day 30 Checkpoint**:
    - Legal entity registered: Yes/No.
    - Mainnet program IDs published in README: Yes/No.
    - Superteam Earn grant application submitted: Yes/No.

### Month 2: Traction and Foundation Application
- **Week 5**:
  - Primary (Score Builder): Implement a referral and fee-sharing mechanism inside the smart contract to incentivize external integrations.
  - Secondary (Relationship Builder): Submit a pull request or request integration with local Solana projects/directories.
- **Week 6**:
  - Primary (Score Builder): Launch a marketing campaign targeting Solana builders to use the marketplace, aiming for 100+ weekly active wallets.
  - Secondary (Application Builder): Draft the Solana Foundation Developer Grant application.
- **Week 7**:
  - Primary (Score Builder): Integrate Jupiter Swap API into the frontend, allowing users to pay with any SPL token, which automatically swaps to USDC/SOL for the escrow deposit.
  - Secondary (Application Builder): Share the Foundation grant draft with 2 local Superteam members or mentors for critical review.
- **Week 8**:
  - Primary (Application Builder): Submit the Solana Foundation Developer Grant application (target: $15,000 - $30,000 milestone-based grant).
  - **Day 60 Checkpoint**:
    - 100+ unique wallets processed on-chain on mainnet: Yes/No.
    - Jupiter Swap integration live on production demo: Yes/No.
    - Solana Foundation Grant application submitted: Yes/No.

### Month 3: Scale & Accelerator Prep
- **Week 9**:
  - Primary (Score Builder): Publish a public analytics dashboard (using Dune Analytics or custom UI) verifying on-chain transactions, fee revenue, and volume.
  - Secondary (Relationship Builder): Participate in a Solana regional community call or present the project at a local meetup.
- **Week 10**:
  - Primary (Score Builder): Grow the Discord server to 500+ active members and Twitter/X to 2,000+ followers through tutorial contents and weekly developer Q&A spaces.
  - Secondary (Application Builder): Draft a Colosseum Accelerator application (ready for the next cohort window).
- **Week 11**:
  - Primary (Score Builder): Run a code audit/self-review walkthrough document and publish it in the repository to establish documentation completeness.
  - Secondary (Relationship Builder): Reach out to Colosseum alumni for feedback on the application and warm intros.
- **Week 12**:
  - Primary (Outcome): Review all traction metrics, update the project's Pitch Deck, and prepare for the Colosseum cohort application deadline.
  - **Day 90 Checkpoint**:
    - Discord community >500 members: Yes/No.
    - Published on-chain analytics dashboard: Yes/No.
    - Colosseum Accelerator application drafted and reviewed: Yes/No.

### Score Projections
- **90-day fully executed score**: **84 / 100** (moving into Accelerator-ready tier, qualifying for Alliance DAO and Colosseum Accelerator).
- **30-day (Weeks 1-4) executed score**: **76 / 100** (mainnet deployment + SDK docs + Squads multisig).
- **No action taken score**: **66 / 100**.
