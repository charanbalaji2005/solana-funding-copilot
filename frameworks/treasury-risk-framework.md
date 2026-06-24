# Treasury Risk Framework

---

## Risk Levels

### Risk Level 1: Critical (Stop — do not accept funds until resolved)
- Single-signer hot wallet for grants >$5k
- No legal entity for grants >$25k
- Undocumented team token distribution

### Risk Level 2: High (Resolve within 30 days of funding)
- 2-of-3 multisig with all signers in same location
- No hardware wallet backup for any signer
- Token unlock schedule undocumented

### Risk Level 3: Moderate (Resolve before next funding round)
- No audit for financial protocol holding >$100k
- No formal treasury management process
- Vesting contracts not deployed on-chain

### Risk Level 4: Low (Best practice, resolve when capacity allows)
- No emergency signer rotation plan
- Treasury reporting is informal
- No insurance or protocol coverage

---

## Squads Multisig Configuration Guide

Recommended configurations by funding size:

| Grant Size | Multisig | Signers |
|-----------|---------|---------|
| <$5k | Not required (hardware wallet minimum) | 1 |
| $5k-$25k | 2-of-3 Squads | 2 founders + 1 advisor |
| $25k-$100k | 2-of-3 Squads minimum, 3-of-5 preferred | 2-3 founders + 1-2 independent |
| >$100k | 3-of-5 Squads required | 2-3 founders + 1 legal/advisor + 1 independent |

Setup: squads.so — Solana-native multisig with programmable transaction approval, time locks, and spending limits.

---

## Token Economics Risk Checklist

Before accepting investor funding with token component:
- [ ] Total supply fixed and documented
- [ ] Team allocation percentage documented and reasonable (<20% for public networks)
- [ ] Team token cliff and vest deployed on-chain (not just in a Google Doc)
- [ ] Treasury allocation has a defined governance process
- [ ] Ecosystem/community allocation has a defined distribution mechanism
- [ ] Token utility is documented (what does the token do?)
- [ ] Legal opinion obtained on token classification (security? utility? governance?)
