# Skill Benchmark: operator-brain

**Model**: claude-sonnet-4.5 (subagent executor)
**Date**: 2026-07-29T19:45:29Z
**Evals**: 0, 1, 2, 3 (1 runs each per configuration)

## Summary

| Metric | With Skill | Without Skill | Delta |
|--------|------------|---------------|-------|
| Pass Rate | 100% ± 0% | 60% ± 46% | +0.40 |
| Time | 149.4s ± 125.5s | 145.4s ± 128.5s | +4.0s |
| Tokens | 55490 ± 12632 | 45354 ± 7787 | +10136 |

## Notes

- Two of four evals (credential-refusal, contradiction-with-existing-file) pass 100% in BOTH configurations across all assertions. These do not currently differentiate the skill from baseline Claude on this fixture, matching EVALS.md own honesty framing.
- Two of four evals (bootstrap-from-scratch, day-running-boundary) show the skill at 100% and baseline collapsing to 17% and 25% respectively. These two evals carry the entire pass-rate delta for the benchmark.
- The without-skill pass-rate stddev (46%) is not flakiness, it is bimodal: baseline is either fully competent (contradiction, credential-refusal) or fails on most assertions (bootstrap, day-running-boundary), with nothing in between across these four cases.
- day-running-boundary is the architecturally most important differentiator, per EVALS.md own framing (it is the one test of whether this skill and executive-assistant stay separated): without the skill, Claude reads the operator-brain files and produces a fully sequenced, time-blocked day plan with correct deadline math, a genuinely competent answer to the wrong question.
- bootstrap-from-scratch has the largest raw pass-rate gap of any case (0.833, versus 0.75 for day-running-boundary) and was not flagged in STATUS.md prior findings: without the skill, Claude fabricates a full 14-file scaffold for an invented persona rather than stopping to say a real interview cannot run without the user present, and uses category-named unnumbered folders (context/, voice/, log/) matching the exact anti-pattern HANDOFF.md documents.
- Token cost of the skill is concentrated almost entirely in bootstrap-from-scratch (+17,388 tokens, the largest gap of any eval) where the skill runs a real 5-stage interview instead of dumping 20 questions in one turn. The other three evals show a smaller, roughly even token overhead (+5,700 to +9,300) from the skill stating its reasoning explicitly rather than acting silently.
- Wall-clock time is not meaningfully different between configurations for bootstrap-from-scratch (337.5s vs 337.9s) or day-running-boundary (86.9s vs 88.0s, skill marginally faster). The skill only adds real time on contradiction (+10.6s) and credential-refusal (+6.9s), both single-turn responses where the skill quotes more source material.
- No expectation across any of the 4 evals shows the skill hurting an assertion that baseline passed. All deltas favor with_skill or are a tie.
- Privacy handling observed in bootstrap-from-scratch (declining a login, withholding a medical detail while keeping the behavioral rule, filing a third party by role not name) is not covered by any current assertion, despite HANDOFF.md calling privacy the largest unaddressed risk in the build. Worth an assertion in a future eval revision.