# Security CTF Writeups

My solutions and audit-style reports for
[Ethernaut](https://ethernaut.openzeppelin.com/) and
[Damn Vulnerable DeFi](https://www.damnvulnerabledefi.xyz/).

> ⚠️ **Spoiler warning:** this repo contains full solutions.
> Try the challenges yourself first.

## Progress

### Ethernaut

| # | Level | Bug class | Report |
|---|-------|-----------|--------|
| 01 | Fallback | Access control | [Read](ethernaut/reports/01-fallback.md) |
| 02 | Fallout | | ⬜ |
| 03 | Coin Flip | | ⬜ |
| 04 | Telephone | | ⬜ |

### Damn Vulnerable DeFi

| # | Challenge | Bug class | Report |
|---|-----------|-----------|--------|
| 01 | Unstoppable | | ⬜ |
| 02 | Naive Receiver | | ⬜ |
| 03 | Truster | | ⬜ |

## Run a solution

```bash
cd ethernaut
forge test --match-path test/Fallback.t.sol -vvv
```

## Disclaimer

The contracts here are intentionally vulnerable. Never deploy them with real funds.