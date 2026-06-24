# Ecosystem Fit Framework

---

## The Four Layers of Solana Ecosystem Fit

A project achieves strong ecosystem fit when it operates positively across all four layers. Grant reviewers and accelerator interviewers probe each layer. Gaps at any layer reduce acceptance probability.

### Layer 1: Technical Necessity
**Question: Does Solana's technical architecture provide a genuine capability that is required for this product to work?**

Strong fit: The product breaks or becomes uneconomical on other chains.
Weak fit: The product works on Solana but would also work on Polygon, Base, or Ethereum L2.

Solana-specific technical advantages to leverage:
- Sealevel parallel execution → products needing horizontal transaction scaling
- Sub-second finality → real-time applications, games, DePIN state updates
- Low and predictable fees → micropayments, high-frequency interactions, IoT
- Token-2022 extensions → programmable compliance, transfer hooks, confidential transfers
- cNFT / ZK compression → massive-scale digital asset issuance at near-zero cost
- Native staking and validator economics → liquid staking, staking derivatives, DePIN rewards
- Solana Mobile + Seeker → mobile-first crypto UX with hardware attestation

### Layer 2: Protocol Composability
**Question: Does the product compose with Solana protocols in a way that creates atomic value?**

Composability creates ecosystem fit because:
1. The project routes value through existing Solana protocols (increasing their fee revenue)
2. The project can only achieve its function atomically (cross-chain atomic calls are not possible)
3. The project creates a new surface for other protocols to build on top of

Composability examples:
- "Our yield optimizer calls Kamino, Drift, and MarginFi in a single transaction to rebalance positions"
- "Our NFT rental protocol integrates with Tensor listings to surface rentable inventory"
- "Our analytics feed is read by 15 other protocols via CPI"

### Layer 3: User Base Overlap
**Question: Does the product serve users who are already in the Solana ecosystem?**

The strongest ecosystem fit comes from serving existing Solana users — not from onboarding Web2 users to Solana "via" this product. Both are valid, but existing-user products are grant-preferred because they grow ecosystem activity immediately.

Existing-user products: DeFi tools, NFT infrastructure, gaming on-chain tools, developer tooling, wallet features.
New-user products: Consumer apps that happen to use Solana as a backend — valid but requires stronger onboarding narrative.

### Layer 4: Ecosystem Growth Contribution
**Question: If this project succeeds, does the Solana ecosystem grow in a measurable way?**

Strongest contributions:
- Brings new users from Web2 to Solana (user growth)
- Creates a new protocol primitive others build on (infrastructure growth)
- Increases developer tooling quality (developer growth)
- Increases TVL or transaction volume in a category (economic growth)
- Provides public-good infrastructure (data, indexing, analytics)

Weakest contributions:
- "We grow our own user base" — does not constitute ecosystem growth
- "We will be famous and that reflects well on Solana" — not measurable

---

## Ecosystem Fit Statement Generator

After running the 5-question fit test from ecosystem-fit.md, generate the following structured statement for use in grant and accelerator applications:

**Template:**
"[Project name] is built on Solana because [Layer 1 technical necessity in one sentence]. We compose with [specific protocols] to [specific function that requires atomic execution]. Our [primary metric: users/TVL/transactions] are drawn from existing Solana wallet holders, and our open [SDK/API/primitive] will enable [specific number or type] of other projects to [specific function]. If we succeed, [specific measurable ecosystem outcome]."

**Example:**
"StreamPay is built on Solana because sub-second finality enables real-time per-second payroll streaming that is economically impossible on Ethereum mainnet at our fee structure. We compose with Marinade for staked SOL yield on idle salary float and Pyth for real-time currency conversion in international payments. Our user base is 3,000 Solana wallet holders in Southeast Asia, and our open streaming SDK has been forked by 4 other projects in the Superteam SEA community. If we succeed, we increase Marinade TVL by an estimated $500k in locked salary float and bring 10,000 new Solana wallets from unbanked workers."
