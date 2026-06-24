# Startup Stage Framework

---

## Stage Detection Decision Tree

```
START
  |
  +--> Is the problem defined and is there a specific target user?
       |
       NO --> Stage 0 (Pre-Idea)
       |
       YES --> Is there any working code?
               |
               NO --> Stage 1 (Idea)
               |
               YES --> Is it deployed anywhere (devnet or mainnet)?
                       |
                       NO --> Stage 2 (Pre-MVP)
                       |
                       YES --> Are there any real external users?
                               |
                               NO --> Stage 3 (MVP)
                               |
                               YES --> Is there consistent week-over-week growth?
                                       |
                                       NO --> Stage 4 (Early Traction)
                                       |
                                       YES --> Stage 5 (Growth)
```

---

## Stage Transition Evidence Matrix

The evidence required to move from one stage to the next:

| Transition | Required Evidence |
|-----------|------------------|
| 0 -> 1 | Written one-sentence problem + named target user |
| 1 -> 2 | Public GitHub repo with code that runs |
| 2 -> 3 | Devnet OR mainnet program ID (publicly verifiable) |
| 3 -> 4 | 10+ transactions from wallets not controlled by the team |
| 4 -> 5 | 4 consecutive weeks of growth in any metric (users, TVL, volume) |

---

## Funding Access by Stage (Summary)

| Stage | Best first move | Second move | Not yet |
|-------|----------------|-------------|---------|
| 0 | Use idea-sprint skill | — | Everything |
| 1 | Enter Colosseum hackathon | Superteam bounty ($50-$500) | Grants, accelerators, investors |
| 2 | Ship devnet deployment | Enter hackathon | Foundation grants, accelerators |
| 3 | Apply to Superteam Earn grant | Enter Colosseum | Alliance, investor conversations |
| 4 | Apply to Foundation grant | Apply to Colosseum Accelerator | Tier-1 VCs |
| 5 | Apply to Alliance DAO | Open angel conversations | Pause grants (ROI too low) |
