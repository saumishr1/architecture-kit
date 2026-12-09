---
name: evidence-grading
description: How to label, source and verify evidence in architecture work. Use whenever a claim, number or citation goes into research, design, evidence or an ADR, and when spot-checking citations.
---

# Evidence grading

## Labels (every factual claim carries one)
| label | meaning | examples |
|-------|---------|----------|
| **Direct** | primary source or own reproduced measurement | spec, RFC, official docs, peer-reviewed paper, reproducible public benchmark, our `run.sh` output |
| **Indirect** | secondary or analogous | engineering blog, conference talk, vendor marketing, case study of a different system, Stack Overflow |
| **None** | no source: inference or judgement | "Assumption: …", design reasoning |

A claim built from several sources takes the label of its weakest load-bearing source.

## Source tiers (prefer higher)
1. Standards, specs, official documentation, source code
2. Peer-reviewed papers, reproducible benchmarks with published method
3. Practitioner reports from named organisations running it in production
4. Vendor material, analyst reports
5. Anonymous posts, forums

## Citation format
`<claim> — [source title](url) (Direct|Indirect, tier N, accessed YYYY-MM-DD)`. Quote the exact sentence for any number.

## Numbers
- Never invent a number. "Unknown — needs experiment" is a valid answer.
- Benchmarks: record hardware, versions, load shape, n and percentile. A number without conditions is Indirect at best.
- Vendor numbers are Indirect even when published on the vendor's official site.

## Verifying a citation (spot-check)
Open the source and record one verdict:
- **Supported**: the source states the claim at the stated strength.
- **Overstated**: the source says something weaker or narrower.
- **Not supported**: the source does not say it.
- **Unreachable**: cannot be opened; the claim drops to None until re-sourced.
Re-label any claim that is not Supported.

## Paper-study scoring
Without our own measurement, a success criterion is **Met** only on Direct evidence under comparable conditions. Otherwise it is **Unproven** with its best label.
