# Worked illustration

An illustration of the full output of [`/invisible-work-audit`](../SKILL.md). It is not a real run: the team, the company and every number are invented to show the shape of the output.

## Input
- **Activities:** "Tool admin for Productboard and Jira. Running weekly product reviews. Maintaining customer feedback inbox. Building quarterly reports for the board. Training new PMs on processes. Coordinating launch checklists with marketing. Managing NPS survey cadence. Maintaining the product metrics dashboard."
- **Team size:** 2 people
- **Org context:** 8 PMs; the product ops team reports to the head of product
- **Concern:** "Leadership is asking if we need a dedicated product ops team or if PMs can just do this themselves"

## Output

### Activity Inventory

| Activity | Category | Who benefits | Frequency | If it stopped |
|---|---|---|---|---|
| Tool admin for Productboard and Jira | Foundation | PMs, engineering | Daily | The two tools drift apart; PMs build workarounds |
| Maintaining the product metrics dashboard | Foundation | PMs, leadership | Weekly | Numbers go stale; each PM pulls their own |
| Running weekly product reviews | Amplification | PMs, leadership | Weekly | Leaders ask each PM for status one by one |
| Maintaining the customer feedback inbox | Amplification | PMs, customers | Daily | Feedback sits unread; the same request is logged several times |
| Training new PMs on processes | Amplification | New PMs, their teams | Ad hoc | New PMs learn by trial and error |
| Coordinating launch checklists with marketing | Shield | Marketing, sales, customers | Per launch | Launches go out with teams unprepared |
| Managing NPS survey cadence | Strategic | Leadership, PMs | Quarterly | The trend line breaks; surveys overlap or lapse |
| Building quarterly reports for the board | Strategic | Leadership, board | Quarterly | A senior PM or the head of product builds it by hand |

### The Invisible Impact

**Foundation work** (tool admin, dashboard maintenance)
- What the team does: keeps Productboard, Jira and the metrics dashboard accurate and in step with each other.
- Who benefits: every PM and engineer who plans from those tools.
- 1 week without it: PMs start creating workarounds. Data in Productboard drifts from Jira.
- 1 month: Two sources of truth emerge. PMs argue about priorities based on different data.
- 1 quarter: Tool adoption drops. The team is back to spreadsheets and tribal knowledge.

**Amplification work** (weekly reviews, feedback inbox, PM training)
- What the team does: gets customer feedback, status and process knowledge to the people who need it.
- Who benefits: PMs first, then leadership.
- 1 week without it: The weekly review is cancelled or run from memory. Feedback goes unread.
- 1 month: Leaders ask PMs for status directly, several times a week. Customers who wrote in hear nothing.
- 1 quarter: Each PM runs their own process. A new PM takes far longer to become useful. Roadmap choices rest on the feedback each PM happens to remember.

**Shield work** (launch checklists with marketing)
- What the team does: makes sure marketing, sales and support know what is launching and when.
- Who benefits: go-to-market teams and customers.
- 1 week without it: The next launch has no single checklist; each PM improvises.
- 1 month: A launch reaches customers before support has been briefed.
- 1 quarter: Marketing stops trusting launch dates and plans late, so launches land quietly.

**Strategic work** (NPS cadence, board reporting)
- What the team does: produces the numbers leadership and the board use to judge the product.
- Who benefits: leadership and the board.
- 1 week without it: Nothing visible.
- 1 month: The next NPS wave is late or skipped.
- 1 quarter: The board report is assembled in a rush by someone senior, from data nobody has checked.

### Quantification Framework

All figures are estimates. Precision is low everywhere except the team's own cost.

- **Time saved for others:** an estimated 12 hours per PM per week across 8 PMs. 8 x 12 = 96 hours a week. `[REVIEW: estimate needs validation. 96 hours is more than the 80 hours the two-person team works, so it holds only if PMs would be slower at this work than specialists. Ask PMs to log a week.]`
- **Decisions enabled:** the weekly product review (about 50 a year), four quarterly board reports and four NPS readouts all depend on this work.
- **Risk avoided:** no incident log was provided, so no count of prevented problems can be claimed. `[REVIEW: start logging near-misses caught by the launch checklist]`
- **Velocity impact:** not measurable from the inputs. The proxy is PM time spent with customers, which this work protects.

### Leadership Narrative

Product ops exists so that our 8 PMs can spend their time with customers and on strategy instead of on tool maintenance, reporting and process coordination. Today the 2-person product ops team gives back an estimated 12 hours per PM per week. That is 96 hours a week, about 2.4 full-time PMs' worth of capacity kept for high-value work.

When leadership gets a single, accurate view of product progress without asking 4 people, that's product ops. When a launch goes smoothly because every team knew what was coming, that's product ops. When the board report is ready on time with numbers that match the dashboard, that's product ops.

The question isn't whether PMs can do this work. They can. The question is whether that is the best use of a PM's time at our current scale. Moving this work to PMs does not remove it: it spreads it across eight people who will each do it differently, and it takes the hours from customer and strategy work. We recommend keeping the team and reviewing this audit's numbers again in two quarters, once they are measured and not estimated.

### Recommendations

- **Make more visible:** publish a one-page monthly note with launches coordinated, feedback items routed and hours of reporting done. Open the weekly product review with the dashboard the team maintains.
- **Automate or eliminate:** the Productboard to Jira sync is a candidate for automation. Check whether the feedback inbox can be tagged automatically on arrival.
- **Underinvested:** new-PM training is ad hoc. A short written onboarding path would reduce repeat effort each time someone joins.
- **Measure going forward:** PM hours spent on admin (a one-week log each quarter), share of launches with a completed checklist, and time from feedback received to feedback routed.

### Financial Valuation

Illustrative figures. The hourly cost and team cost are invented for this example.

- **Time-to-money conversion:** 96 hours a week x $95 fully loaded PM hourly cost = $9,120 a week. $9,120 x 48 working weeks = $437,760 a year.
- **Risk prevention value:** one launch that reaches customers before support and sales are briefed, estimated at $40,000 in support load and discounts. One board report built on unchecked data that has to be corrected, estimated at $20,000 of senior time and credibility. $40,000 + $20,000 = $60,000 a year. `[REVIEW: estimate needs validation]`
- **Staffing ROI:** value is $437,760 + $60,000 = $497,760. Team cost is $340,000 a year. $497,760 / $340,000 = 1.46.

| Metric | Estimate | Confidence |
|--------|----------|-----------|
| Weekly PM capacity recovered (hours) | 96 | Low |
| Annual value of recovered capacity | $437,760 | Low |
| Estimated risk prevention value (annual) | $60,000 | Low |
| Product ops team cost (annual) | $340,000 | Known |
| **ROI ratio** | **1.5:1** | Low |

For every $1 spent on product ops, the org recovers about $1.50 in PM capacity and avoided costs. The ratio rests almost entirely on the 12 hours per PM estimate, so validating that number is the first job.
