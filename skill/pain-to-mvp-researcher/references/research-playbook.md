# Research Playbook

## Evidence quality

Prefer signals in this order:

1. Repeated complaints across multiple threads, reviews, or comments
2. Detailed descriptions of broken workflows
3. Mentions of spreadsheets, DMs, manual tracking, copy-paste, or tool switching
4. Mentions of lost time, missed revenue, risk, or anxiety
5. Requests for recommendations or "is there a tool for this?"

Down-rank:

- memes
- venting without a concrete workflow
- niche one-off technical issues
- pains that need deep offline operations to solve first
- ideas that require a marketplace, heavy network effects, or enterprise procurement on day one

## Pain clustering heuristic

Merge posts into the same cluster when they share:

- the same user job
- the same bottleneck
- the same workaround category
- the same desired outcome

Do not merge just because the wording is similar.

## MVP selection heuristic

Choose opportunities that satisfy most of these:

- narrow entry point
- visible user value in first session
- simple database-backed workflow
- can be delivered with auth, CRUD, notifications, dashboards, or lightweight automation
- can plausibly deploy on Vercel with Supabase as the system of record

Avoid top picks that depend on:

- deep mobile-native features
- expensive AI inference as the entire value proposition
- high-trust regulated workflows without domain validation
- complex two-sided network effects

## Task sizing heuristic

Keep tasks small enough to estimate and sequence. Prefer 10 to 25 tasks per MVP, not a vague epic list.

Good task wording:

- "Design Supabase schema for recurring issue reports"
- "Implement onboarding flow for first workspace creation"
- "Deploy preview environment to Vercel and verify Supabase env wiring"

Avoid task wording like:

- "Build backend"
- "Do frontend"
- "Set up everything"
