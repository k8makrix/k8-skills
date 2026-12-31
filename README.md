# k8-skills

106 agent skills for product, research, design, engineering and team work, written by [Kate Makrigiannis](https://k8mak.com/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) from consulting practice. A skill is one text file that tells an AI agent how to do one job: what to ask you for, the steps, and how to check its own work.

Free, MIT licence, no account.

## Start in two minutes

**1. Install a skill.** In a terminal, with Node installed:

```bash
npx skills add k8makrix/k8-skills --skill rice-score
```

It asks which agent to use. Leave off `--skill rice-score` to choose from the full list.

**2. Open your agent in any folder and say what you are working on:**

```
Use /rice-score on these five ideas: saved searches, CSV export, single sign-on, dark mode, a faster dashboard.
We have 400 customers, mostly small finance teams, and three engineers for one quarter.
Problem: deals stall on security reviews. Success: five more deals won by June.
```

**3. Answer what it asks.** You get a scored table with the math shown. If something is missing, the skill stops and asks. The more you say up front, the less it asks.

### Other ways to install

| You want | Do this |
|---|---|
| No Node | Download this repo, then run `./install.sh rice-score` (Claude Code) or `./install.sh --agent codex rice-score` (Codex, Copilot) |
| All 106 at once | `./install.sh --all`. It never overwrites a skill you already have unless you add `--force` |
| See what is here | `./install.sh --list`, or the tables below |
| Another agent | Copy `skills/<name>/` into the folder your agent reads |
| An agent to choose for you | Point it at [`llms.txt`](llms.txt) or [`catalog.json`](catalog.json) |

## Good first skills

| Your week | Skill |
|---|---|
| Everything is a priority | [`2x2-prioritize`](skills/2x2-prioritize/SKILL.md), [`rice-score`](skills/rice-score/SKILL.md) |
| Nobody agrees how this process works | [`event-storm`](skills/event-storm/SKILL.md) |
| Customers get stuck and we don't know where | [`journey-map`](skills/journey-map/SKILL.md) |
| The strategy is written. Is it any good? | [`strategy-bar-raiser`](skills/strategy-bar-raiser/SKILL.md) |
| We're about to test this with real people | [`usability-test-plan`](skills/usability-test-plan/SKILL.md) |
| This pull request needs a second look | [`code-review`](skills/code-review/SKILL.md) |

## How proven is each one?

Every skill says so in its Examples section, and the tables below repeat it.

Run more than once: 6 · Run once: 3 · Not run: 97

- **Compared:** run with and without the skill on the same task, judged by someone who did not write it.
- **Reviewed:** a real run that a second person checked.
- **Run more than once / Run once:** real runs, no outside reader.
- **Not run:** no recorded run on real work. The method comes from practice; the file itself is untested.

Most say "Not run" today. If you use one on real work, [tell Kate how it went](https://k8mak.com/contact/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).

## Every skill

<details><summary><b>Product</b> (15)</summary>

| Skill | What it does | Evidence |
|---|---|---|
| [`2x2-prioritize`](skills/2x2-prioritize/SKILL.md) | Sort features, tasks or ideas onto a 2x2 matrix on the axis pair you pick (impact and effort, impact and feasibility, importance and urgency, or others), with a reason for each placement, an action order and a kill list. | Not run |
| [`accessibility-ac-generate`](skills/accessibility-ac-generate/SKILL.md) | Generate testable, WCAG-mapped accessibility acceptance criteria for a user story, each with a test method and optional Gherkin. | Not run |
| [`accessibility-remediation-plan`](skills/accessibility-remediation-plan/SKILL.md) | Turn accessibility audit findings into a prioritized, effort-sized remediation backlog with a sprint roadmap. | Not run |
| [`beta-to-ga-plan`](skills/beta-to-ga-plan/SKILL.md) | Plan the move from beta to general availability: a readiness verdict against the beta success criteria, a migration path, a deprecation and communication plan, and a launch readiness checklist. | Run once |
| [`board-prep`](skills/board-prep/SKILL.md) | Prepare board meeting or investor update materials: a board packet outline, anticipated questions with prepared answers, a verbal prep guide and a post-meeting follow-up. | Not run |
| [`causal-inference-guide`](skills/causal-inference-guide/SKILL.md) | Select and design a causal inference approach for a product question: method selection, assumptions audit, analysis plan and how to communicate the result. | Not run |
| [`data-governance-playbook`](skills/data-governance-playbook/SKILL.md) | Build a practical data governance playbook (ownership, naming, lifecycle, quality, access and a rollout plan) for a team without data engineers to enforce it. | Not run |
| [`deal-qualification-framework`](skills/deal-qualification-framework/SKILL.md) | Qualify a deal with MEDDPICC, BANT or a lightweight consulting framework, evidence-based scoring and a go/no-go recommendation. | Not run |
| [`experimentation-launch`](skills/experimentation-launch/SKILL.md) | Stand up an experimentation practice from zero by chaining a maturity assessment, an operating model, a first experiment and an A/B test plan. | Not run |
| [`experimentation-operating-model`](skills/experimentation-operating-model/SKILL.md) | Design how experimentation works at an organization: team structure, the operating model quadrant, an 8-stage experiment pipeline and a flywheel investment plan. | Not run |
| [`moscow`](skills/moscow/SKILL.md) | Sort features, requirements or stories into Must Have, Should Have, Could Have and Won't Have for one release, with a reason for each, a capacity check and a scope summary to share. | Not run |
| [`objective-kr-coach`](skills/objective-kr-coach/SKILL.md) | Coach a team to one objective and 3-5 measurable KRs, prepare a quarterly OKR workshop with three options, or design an L1-L4 cascade from strategy to squad KRs. | Not run |
| [`rice-score`](skills/rice-score/SKILL.md) | Rank features, initiatives or backlog items with RICE (Reach, Impact, Confidence, Effort) in a table that shows the math and the reason behind every score. | Run more than once |
| [`sprint-report`](skills/sprint-report/SKILL.md) | Generate a one-page iteration report for stakeholders: what shipped, what carried over and why, what you learned, what's next and what you need, from your tracker and notes or from git commits and merged PRs. | Not run |
| [`statistical-test-selector`](skills/statistical-test-selector/SKILL.md) | Choose the right statistical test, check its assumptions, size the sample and interpret results correctly. | Not run |

</details>

<details><summary><b>Research and design</b> (15)</summary>

| Skill | What it does | Evidence |
|---|---|---|
| [`card-sort-plan`](skills/card-sort-plan/SKILL.md) | Plan a card sort from objectives to IA recommendations: sort type, card list, facilitation, analysis method and how results become a structure. | Not run |
| [`component-spec`](skills/component-spec/SKILL.md) | Write a specification for one design system component: a README head, anatomy, variants, states, accessibility and usage guidelines. | Run more than once |
| [`design-critique`](skills/design-critique/SKILL.md) | Plan and run a structured design critique: roles, ground rules, time-boxed rounds, an async option and a synthesis with owned action items. | Not run |
| [`design-handoff`](skills/design-handoff/SKILL.md) | Write annotated design handoff documentation for engineering: component inventory, behavior specs, responsive rules, accessibility requirements and copy specs. | Not run |
| [`diary-study-plan`](skills/diary-study-plan/SKILL.md) | Plan a diary study from objectives to analysis framework: study parameters, prompts, check-in cadence, participant guide and analysis phases. | Not run |
| [`inclusive-research-plan`](skills/inclusive-research-plan/SKILL.md) | Plan user research that includes participants with disabilities: representation targets, an accommodation checklist, recruitment sources and session adjustments. | Not run |
| [`interaction-pattern-library`](skills/interaction-pattern-library/SKILL.md) | Catalog and specify the interaction patterns a product uses (loading, feedback, disclosure, navigation), with behavior, timing, states, accessibility and a consistency report. | Run more than once |
| [`journey-map`](skills/journey-map/SKILL.md) | Map one persona pursuing one goal as a customer journey map, service blueprint or product experience map, grounded in research and ending in prioritized opportunities. | Run more than once |
| [`persona-board`](skills/persona-board/SKILL.md) | Simulate a panel discussion with a loaded set of persona files, in panel, deep-dive or consensus mode. | Not run |
| [`research-repository`](skills/research-repository/SKILL.md) | Design a research insight repository as a blueprint for your own tool: taxonomy, nugget format, connection rules, governance and an adoption diagnosis. | Not run |
| [`screener-design`](skills/screener-design/SKILL.md) | Write a participant screening survey with qualifying questions, a qualification matrix, a recruitment plan and an outreach message. | Not run |
| [`service-blueprint-design`](skills/service-blueprint-design/SKILL.md) | Map a service end to end in five layers, from what the customer sees to the systems behind it, with a failure-point table, service metrics and prioritized fixes. | Not run |
| [`survey-design`](skills/survey-design/SKILL.md) | Design a survey from objectives to analysis plan: question flow, scales, a bias check, a distribution and sample plan and an analysis approach. | Not run |
| [`usability-findings`](skills/usability-findings/SKILL.md) | Synthesize usability test sessions into task success metrics, severity-scored findings, patterns and a stakeholder-ready summary. | Not run |
| [`usability-test-plan`](skills/usability-test-plan/SKILL.md) | Design a usability test from objectives to moderator guide: success metrics, task scenarios, moderator and observer guides, logistics and an analysis plan. | Not run |

</details>

<details><summary><b>Engineering and quality</b> (38)</summary>

| Skill | What it does | Evidence |
|---|---|---|
| [`accessibility-test-plan`](skills/accessibility-test-plan/SKILL.md) | Write an accessibility test plan with Gherkin scenarios for screen readers, keyboard and voice control, split into automated and manual checks by WCAG level. | Not run |
| [`adr-generate`](skills/adr-generate/SKILL.md) | Document an architecture decision as an Architecture Decision Record: context, decision drivers, alternatives, trade-offs, consequences, follow-up actions and revisit triggers. | Not run |
| [`ai-test-gen`](skills/ai-test-gen/SKILL.md) | Generate test cases with AI from Gherkin acceptance criteria, existing code, or both, with a review annotation on every test. | Not run |
| [`api-test-plan`](skills/api-test-plan/SKILL.md) | Design Gherkin test scenarios for every endpoint of a REST, GraphQL or gRPC API: success, error, auth, pagination and rate limiting, each with a test level. | Not run |
| [`boris-model`](skills/boris-model/SKILL.md) | Translate Event Storming outputs into a Boris model: services, the sync and async interactions between them, traced flows, patterns and API candidates. | Not run |
| [`build-vs-buy`](skills/build-vs-buy/SKILL.md) | Evaluate whether to build a capability in-house, buy a commercial product or adopt open source, with 3-year TCO, a weighted scored comparison and an honest recommendation. | Not run |
| [`code-review`](skills/code-review/SKILL.md) | Review a code change and return a verdict, must-fix issues and suggestions tied to file and line, plus acceptance criteria and test coverage. | Not run |
| [`data-model-design`](skills/data-model-design/SKILL.md) | Design entities, fields, relationships and admin configuration for a schema non-technical users can understand and extend. | Not run |
| [`debug-assist`](skills/debug-assist/SKILL.md) | Work a bug from symptom to verified fix: ranked hypotheses, the cheapest test for each, the root cause, a fix with a test, and a call on whether it signals something larger. | Not run |
| [`doc-maintain`](skills/doc-maintain/SKILL.md) | Find the docs and comments a code change affects and propose exact, in-style updates for approval. | Not run |
| [`dx-assessment`](skills/dx-assessment/SKILL.md) | Assess developer experience across six dimensions (local dev, CI/CD, code review, knowledge access, on-call, cognitive load) and rank the friction worth fixing. | Not run |
| [`e2e-test-gen`](skills/e2e-test-gen/SKILL.md) | Generate failing Playwright e2e tests from Gherkin acceptance criteria before implementation begins. | Not run |
| [`edge-case-hunt`](skills/edge-case-hunt/SKILL.md) | Systematically find a feature's edge cases through five lenses (user context, data, timing, permissions, integrations) and write them as prioritized Gherkin scenarios. | Not run |
| [`event-storm`](skills/event-storm/SKILL.md) | Prepare, facilitate and capture an Event Storming workshop: a facilitation kit, a timeline of domain events, thin slices, bounded contexts and hot spots. | Not run |
| [`exploratory-test-charter`](skills/exploratory-test-charter/SKILL.md) | Design exploratory testing sessions as structured charters with a mission, personas, a time-box, a notes table and debrief questions. | Not run |
| [`incident-postmortem`](skills/incident-postmortem/SKILL.md) | Write a blameless postmortem for a production incident or a finished project: timeline, contributing factors, response assessment and action items with owners and dates. | Not run |
| [`incident-response-plan`](skills/incident-response-plan/SKILL.md) | Create a security incident response plan: severity levels, playbooks per incident type, roles, notification timelines, evidence preservation and the post-incident process. | Not run |
| [`integration-landscape-map`](skills/integration-landscape-map/SKILL.md) | Map data flows, system dependencies and integration gaps across an ecosystem, ending in a prioritized integration roadmap. | Not run |
| [`migration-plan`](skills/migration-plan/SKILL.md) | Plan a system migration: pick the pattern, map what could break, validate the data, and write the rollback, cutover and communication plans. | Not run |
| [`pinning-tests`](skills/pinning-tests/SKILL.md) | Write pinning (characterization) tests that lock legacy code's current behavior, bugs included, before you change it. | Not run |
| [`production-testing`](skills/production-testing/SKILL.md) | Create a post-launch production testing plan: smoke tests, regression checks, performance thresholds, edge case monitoring and a rollout decision point. | Not run |
| [`quality-dashboard`](skills/quality-dashboard/SKILL.md) | Design a team quality metrics dashboard: pick the metrics that fit the team's pain points, lay out the views and set alert thresholds, as a spec any tool can implement. | Not run |
| [`regression-scope`](skills/regression-scope/SKILL.md) | Define regression test scope for a release: map changed code to the Gherkin scenarios at risk, choose full, targeted or smoke-only, and write a scope document the team can execute. | Not run |
| [`sla-design`](skills/sla-design/SKILL.md) | Design an SLA framework for a service: tiers, the SLIs that matter, targets with the cost of nines, measurement methodology and governance. | Not run |
| [`snap-document`](skills/snap-document/SKILL.md) | Document each bounded context in six categories (APIs, data, external systems and UI, pub/sub events, stories, risks), find the gaps between contexts and build one backlog. | Not run |
| [`synesthesia`](skills/synesthesia/SKILL.md) | Cross-modal diagnostic review that maps code into sensory models (color, sound, shape, texture) to surface hidden architectural issues, then translates them back into engineering action. | Not run |
| [`system-diagram`](skills/system-diagram/SKILL.md) | Generate a high-level architecture or system diagram in Mermaid from a codebase, RFC, transcript or existing diagram, with optional FigJam, Miro, PDF or Gamma export. | Not run |
| [`tdd-implement`](skills/tdd-implement/SKILL.md) | Write the minimum implementation that makes existing failing tests pass, without touching the tests. | Not run |
| [`tdd-refactor`](skills/tdd-refactor/SKILL.md) | Plan and apply a safe refactor of passing code in small steps, running the tests after every one. | Not run |
| [`tdd-tests`](skills/tdd-tests/SKILL.md) | Generate failing tests from a story's Gherkin acceptance criteria, expanded with BVA, ECP and decision tables, and wired as guardrails for a coding agent. | Not run |
| [`tech-debt-assessment`](skills/tech-debt-assessment/SKILL.md) | Assess, categorize and prioritize technical debt with a remediation roadmap, investment framing and a stakeholder summary. | Not run |
| [`technology-roadmap`](skills/technology-roadmap/SKILL.md) | Plan a 6-18 month technology roadmap that ties infrastructure, platform and tooling investments to business goals, with a sunset plan and a one-page executive summary. | Run more than once |
| [`telemetry-readiness-audit`](skills/telemetry-readiness-audit/SKILL.md) | Audit whether a client's logging, tagging and metadata can feed an AI-powered security or analytics tool, before they buy it. | Not run |
| [`test-case-design`](skills/test-case-design/SKILL.md) | Expand Gherkin acceptance criteria with boundary value analysis, equivalence partitioning and decision tables, so gaps show up before anyone writes a test. | Not run |
| [`test-coverage-audit`](skills/test-coverage-audit/SKILL.md) | Map every Gherkin acceptance criterion in a set of stories against the existing test suite, find the gaps and rank them by risk. | Not run |
| [`test-health-report`](skills/test-health-report/SKILL.md) | Produce a periodic test suite health report: AC-to-test traceability, pass rate, flaky tests, execution time and escaped defects, with trends and recommendations. | Not run |
| [`test-strategy`](skills/test-strategy/SKILL.md) | Write a one-page, multi-layer test strategy for a product or feature area: which acceptance criteria get tested at which level, automation priorities, coverage targets and owners. | Not run |
| [`vibe-coding-stack`](skills/vibe-coding-stack/SKILL.md) | Recommend a vibe coding tool stack for a build: one primary AI-first coding or app-building tool, supporting tools, first steps and a graduation path. | Not run |

</details>

<details><summary><b>Assessments</b> (13)</summary>

| Skill | What it does | Evidence |
|---|---|---|
| [`accessibility-maturity-assess`](skills/accessibility-maturity-assess/SKILL.md) | Score an organization's accessibility maturity across five dimensions and write a 90-day action plan. | Not run |
| [`bias-spotter`](skills/bias-spotter/SKILL.md) | Name the cognitive biases likely shaping a product decision, ranked by risk, with debiasing questions, alternative framings and process changes. | Run once |
| [`change-readiness-assessment`](skills/change-readiness-assessment/SKILL.md) | Score an organization's readiness for a specific change across five dimensions, map where resistance sits, name the critical blockers and recommend a path. | Not run |
| [`compliance-map`](skills/compliance-map/SKILL.md) | Map security controls to compliance framework requirements, with a gap analysis, a readiness scorecard and an audit preparation timeline. | Not run |
| [`delivery-diagnose`](skills/delivery-diagnose/SKILL.md) | Run a structured delivery diagnostic: velocity analysis, ranked root-cause hypotheses, what was ruled out, and targeted interventions with success signals. | Not run |
| [`experimentation-maturity-assess`](skills/experimentation-maturity-assess/SKILL.md) | Assess an organization's experimentation readiness across six dimensions, find the binding constraint and build a Crawl/Walk/Run/Fly roadmap. | Not run |
| [`feedback-audit`](skills/feedback-audit/SKILL.md) | Mine accumulated feedback, corrections and validated approaches to surface patterns worth embedding into your practice. | Not run |
| [`identity-permission-audit`](skills/identity-permission-audit/SKILL.md) | Assess cloud identity sprawl and the gap between permissions granted and used, for least-privilege security and clean AI behavioral baselines. | Not run |
| [`measurement-maturity-assessment`](skills/measurement-maturity-assessment/SKILL.md) | Assess a team's measurement maturity across four dimensions and produce a crawl/walk/run improvement roadmap. | Not run |
| [`qa-maturity-assessment`](skills/qa-maturity-assessment/SKILL.md) | Assess a team's quality assurance maturity across 6 dimensions, from acceptance criteria to quality culture, scored on what the team actually does. | Not run |
| [`strategy-bar-raiser`](skills/strategy-bar-raiser/SKILL.md) | Challenge a set of product strategy documents: test the assumptions, benchmark against the best products in the market, check the documents agree, and give a verdict with fixes. | Run more than once |
| [`vendor-security-assessment`](skills/vendor-security-assessment/SKILL.md) | Assess a vendor's security posture with a risk-proportional questionnaire, pass/fail scoring, Red, Yellow or Green ratings, a recommendation and contract security clauses. | Not run |
| [`white-space-analysis`](skills/white-space-analysis/SKILL.md) | Identify invisible queue time between active work steps in multi-handoff processes, with a white-space ratio, a heat map and prioritized fixes. | Not run |

</details>

<details><summary><b>AI</b> (2)</summary>

| Skill | What it does | Evidence |
|---|---|---|
| [`ai-governance-framework`](skills/ai-governance-framework/SKILL.md) | Draft an organization-wide AI governance framework: risk tiers, an acceptable use policy, data handling rules, vendor evaluation criteria, a governance structure and a rollout plan. | Not run |
| [`ai-workflow-redesign`](skills/ai-workflow-redesign/SKILL.md) | Redesign one workflow around AI: map the current steps, classify each for AI potential, and produce the new workflow, a human-AI operating model, an impact estimate and a phased transition plan. | Run once |

</details>

<details><summary><b>Teams and tools</b> (23)</summary>

| Skill | What it does | Evidence |
|---|---|---|
| [`accessibility-statement-draft`](skills/accessibility-statement-draft/SKILL.md) | Draft a public accessibility conformance statement with known limitations, testing methodology, a feedback channel and a remediation timeline. | Not run |
| [`action-tracker`](skills/action-tracker/SKILL.md) | Track, reconcile and surface overdue commitments across workstreams, with draft nudges for the ones slipping. | Not run |
| [`adoption-resistance-playbook`](skills/adoption-resistance-playbook/SKILL.md) | Turn a diagnosis of resistance to a change into a phased intervention plan for each stakeholder group, with a champion network, tripwires and a sponsor briefing. | Not run |
| [`community-engagement-playbook`](skills/community-engagement-playbook/SKILL.md) | Design a community strategy with platform choice, member journey, engagement rituals, moderation, an ambassador program and health metrics. | Not run |
| [`confluence-summarize`](skills/confluence-summarize/SKILL.md) | Summarize a Confluence page into key decisions, action items, open questions and facts vs. opinions, using the Confluence or Rovo MCP. | Not run |
| [`data-narrative-builder`](skills/data-narrative-builder/SKILL.md) | Turn raw metrics (dashboards, OKR scores, velocity, adoption, survey results) into a decision-ready narrative with a headline, evidence, trend and recommendation. | Not run |
| [`docs-dependency-analyzer`](skills/docs-dependency-analyzer/SKILL.md) | Analyze a docs-as-product system for structural integrity: broken references, orphans, missing cross-links, index drift, terminology and duplication. | Not run |
| [`email-ab-test-designer`](skills/email-ab-test-designer/SKILL.md) | Design a statistically rigorous email A/B test: hypothesis, isolated variants, sample size with the math shown, duration, a results framework with confidence intervals, and next tests. | Not run |
| [`feedback-reframer`](skills/feedback-reframer/SKILL.md) | Turn a pile of feature requests, tickets or customer comments into 3-5 outcome themes ranked by severity, each with the underlying problem and questions to investigate. | Not run |
| [`first-14-days`](skills/first-14-days/SKILL.md) | Write a day-by-day plan for the first 14 days of a fractional or consulting engagement: a value thesis, who to meet, what to deliver and the operating rhythm. | Not run |
| [`github-project-setup`](skills/github-project-setup/SKILL.md) | Set up a GitHub project with milestones as epics, typed and prioritized issues, a label taxonomy and a Projects v2 board, using the gh CLI. | Not run |
| [`invisible-work-audit`](skills/invisible-work-audit/SKILL.md) | Build the value case for a product ops or other operational team: an activity inventory, what breaks if the work stops, a time and dollar estimate, and a narrative for leadership. | Not run |
| [`jira-project-setup`](skills/jira-project-setup/SKILL.md) | Set up a Jira project with Epics, Stories, Bugs and Tasks, labels, components and an optional Confluence companion with PRD pages. | Not run |
| [`jira-triage`](skills/jira-triage/SKILL.md) | Auto-categorize and route new Jira issues via Rovo, with a confidence score and a reason for every call, as a report for human review. | Not run |
| [`linear-project-setup`](skills/linear-project-setup/SKILL.md) | Set up a Linear project with milestones, issues, labels and cycle settings through the Linear MCP. | Not run |
| [`miro-review`](skills/miro-review/SKILL.md) | Review a Miro board frame by frame against the latest source of truth and apply approved updates, moving items from mock to confirmed. | Not run |
| [`project-setup`](skills/project-setup/SKILL.md) | Detect which PM tool the team uses, delegate project setup to the matching skill, and register the project in a cross-engagement registry. | Not run |
| [`quality-coaching-plan`](skills/quality-coaching-plan/SKILL.md) | Build a phased coaching plan that moves a team from Gherkin AC to test design, TDD and CI/CD, with measurable exit criteria per phase. | Not run |
| [`rovo-search`](skills/rovo-search/SKILL.md) | Run one natural-language search across Jira, Confluence, Slack and connected sources, and return a ranked, source-linked answer. | Not run |
| [`slack-app-plan`](skills/slack-app-plan/SKILL.md) | Plan a Slack integration from desired outcome to implementation path: pick one approach (webhook, Workflow Builder, Bolt, MCP server or slash command), with scopes, steps and starter code. | Not run |
| [`sprint-status-rovo`](skills/sprint-status-rovo/SKILL.md) | Aggregate one sprint or project status from Jira, Confluence and connected sources like Slack, with blockers, decisions and recommended actions. | Not run |
| [`training-retro`](skills/training-retro/SKILL.md) | Run a 15-minute end-of-day retro during a multi-day training, workshop or boot camp and turn it into tomorrow's curriculum changes. | Not run |
| [`weekly-digest`](skills/weekly-digest/SKILL.md) | Generate a multi-workstream weekly rollup a leader can scan in under 3 minutes: decisions needed, a 30-second summary, workstream status and cross-cutting themes. | Not run |

</details>

Some skills mention a skill that is not in this repo. If it has a public page, the name links to it on [k8mak.com](https://k8mak.com/skills/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills). If it is plain text, you can ignore it.

## Want more than the skills?

- [Book a call](https://k8mak.com/contact/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for help putting these to work on your team.
- [The shop](https://k8mak.com/shop/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) has templates that go with them.

## About this repo

The skills are text: they collect nothing and have no server. Links to k8mak.com carry a tag that says the visit came from here, and nothing about you.

This repo is generated from Kate's own library, last on 2026-12-31, so a pull request here would be overwritten. Send ideas and mistakes through [the contact page](https://k8mak.com/contact/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) instead.

MIT. See [LICENSE](LICENSE).
