---
command: /review-application
description: Score and provide line-level feedback on any grant or accelerator application text.
agent: application-reviewer
---

# /review-application

Reviews an application and produces a score + prioritized feedback + suggested rewrites.

## Required Input

Founder must provide:
1. The application text (pasted in full)
2. The target program
3. The ask amount

If any of these are missing: "Please paste your application text and tell me which program it's for."

## Output

Full application review using the output format from application-review.md:
- Total score (0-100)
- Section scores (5 dimensions)
- Critical issues (max 3) with specific location + before/after rewrites
- Moderate issues
- What is working
- Final verdict: SUBMIT / REVISE / REWRITE / DO NOT SUBMIT
