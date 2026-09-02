# Neyda Larson: AI Builds

I design and ship working AI systems: Claude agents, conversational products,
and no-code and low-code automations that remove manual work. This repo is a
set of case studies from real builds, with the internals shown where I can share
them and the architecture shown where I cannot.

Most people applying for AI roles can talk about AI. This is a record of me
building it: an operator system, a conversational product, a lead-classification
automation, and reusable Claude skills. Most of these run in production today;
one is fully designed and ready to build.

- **Location:** Las Vegas, NV (remote)
- **Email:** hello@neydalarson.com
- **Portfolio:** neydalarson.com
- **LinkedIn:** [linkedin.com/in/neydalarson](https://www.linkedin.com/in/neydalarson)
- **Languages:** English (fluent), Spanish (native)

---

## What is in here

Eight published case studies, organized by project number (AI-01 through AI-09, with AI-08 reserved for career-coach and deliberately unpublished).

| Build | What it is | Detail level |
|---|---|---|
| [AI-01: Lead Magnet AI](AI-01-lead-magnet-ai/) | A Claude conversational product that runs a 10-minute structured diagnostic and delivers a personalized insight in-session | Architecture and design (product IP redacted) |
| [AI-02: Operator Brain](AI-02-operator-brain/) | A full Claude operator system with a memory index, rules, model routing, and documented workflows | Architecture (personal data redacted) |
| [AI-03: Make.com Lead Classifier](AI-03-make-lead-classifier/) | A five-path lead-qualification automation (Tally, Make.com, MailerLite) with waterfall classification logic | Full technical |
| [AI-04: SQL Instructor](AI-04-sql-instructor/) | A Socratic PostgreSQL coach that refuses to just hand over the answer: a fixed reasoning frame, an escalating hint ladder, and heavy visuals | Full technical (skill code included) |
| [AI-05: Executive Assistant](AI-05-executive-assistant/) | A task-tracking skill that runs off a single living board, so state survives past the end of any one conversation | Architecture (genericized skeleton; live task board redacted) |
| [AI-06: Decision Clarity](AI-06-decision-clarity/) | A standalone decision-coaching skill, adapted from the Lead Magnet AI architecture into a general-purpose tool, tested against real user feedback and explicit safety scenarios | Full technical (skill code included) |
| [AI-07: Operator Brain Evaluation](AI-07-operator-brain-evaluation/) | A public meta-skill that interviews a new user and builds their own persistent context system, adapted from the Operator Brain architecture, tested with a graded before-and-after benchmark | Full technical (skill code included) |
| [AI-09: Prompt-Instruction Evaluation](AI-09-prompt-instruction-evaluation/) | A controlled A/B test of a standing prompt instruction, run with locked predictions, a 20-request corpus, and a result reported honestly including a grading gap found after the fact | Full technical (design, corpus, and results published) |

**Reusable skills** live in [`skills/`](skills/) (canonical copies mirrored from Operator_Brain for distribution).

**Unshipped builds** (specced but not started):
- **AI-10: Retrieval Evaluation Harness** (20-25 hrs) — vector search, retrieval evaluation, and statistical hypothesis testing. Blocked on corpus specification.
- **AI-11: Agent Verification Loop** (15-20 hrs) — multi-agent orchestration and verification. Depends on AI-10.

---

## Toolset

**AI and LLM:** Anthropic Claude, Claude Code, prompt engineering, conversation
design, agent architecture, evaluation and guardrails, human-in-the-loop.

**Automation:** Make.com, Tally, MailerLite, webhooks, multi-path routing and
rules-based classifiers, no-code and low-code integration.

**Data and BI:** SQL (PostgreSQL), Power BI and DAX, Python and pandas, Excel.

**Web and delivery:** WordPress, Wix, documentation, requirements gathering.

**Certifications:** Google Data Analytics (2024). Anthropic: AI Fluency: Framework & Foundations, Introduction to Agent Skills, Introduction to Subagents, Claude Platform 101, Introduction to Claude Cowork, Claude Code 101, Claude 101 (all 2026).

---

## A note on what is shown

Operator Brain runs a live business, so its personal data is redacted; the
architecture is shown in full. Lead Magnet AI's system prompt is the product
itself, so it stays unpublished; the conversation design is complete and
deployment is next. Executive Assistant's skeleton is published in full, but
the live task board it reads is personal and stays private. The other four
(Make.com Lead Classifier, SQL Instructor, Decision Clarity, Operator Brain
Evaluation) expose nothing sensitive, so they are published in full, including
the working code. Operator Brain Evaluation is also the newest build here and
has been through two rounds of graded testing, an initial run and a repeat at
three runs per condition that caught and fixed a real credential-refusal gap;
the benchmark in its case study reflects both rounds, not a finished product.
Prompt-Instruction Evaluation
(case study 09) is a different kind of build: the subject being tested is a
prompt instruction, not a shipped product, and its design doc, corpus, and
results are all published, including a grading-protocol gap found and
disclosed after the fact rather than corrected quietly. If you want a live
walkthrough of anything redacted here, reach out and I will screen-share it.
