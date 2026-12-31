# Worked illustration

An invented example that shows every section of the output: the product, the customers and the feedback are invented. Treat it as an illustration of the output shape, not evidence. Linked from [`../SKILL.md`](../SKILL.md).

## Input
- **Raw feedback:** "We need bulk editing. Why can't I export to PDF? The dashboard is too slow. Can you add Slack integration? I keep losing my work when I navigate away. The reports don't match what I see in Salesforce. We need SSO. Why is there no mobile app?"
- **Product context:** B2B analytics tool for revenue ops teams, Series B, 200 customers

## Output

**Feedback Summary:** 8 pieces of feedback analyzed, grouped into 4 clusters. The dominant signal is workflow friction: users are fighting the tool instead of getting value from it. Nothing in the paste says who sent each item, so no pattern by segment or role can be read from it.

**Outcome Themes:**

1. **Workflow friction is blocking daily use** (Severity: High, Frequency: High, 3 of 8 items)
   - Underlying problem: Users can't complete their actual workflows inside the product. Routine work takes too many steps, the tool is slow to respond, and work in progress can be lost.
   - Mapped cluster: In-product friction (3 items). Surface requests: bulk editing, "the dashboard is too slow", "I keep losing my work when I navigate away". Confidence: Medium. Three separate complaints point the same way, but none says which task was interrupted.
   - Upstream questions:
     - What does a typical revenue ops daily workflow look like, and where does our tool fit (or not fit)?
     - Which edits do people want to make in bulk, and how many records at a time?
     - How often do users leave the app to complete a task, and what are they going to?

2. **Data trust deficit** (Severity: High, Frequency: Low, 1 of 8 items)
   - Underlying problem: When reports don't match the source of truth (Salesforce), users lose confidence in all the data, not only the report that was wrong. For an analytics tool that is the core promise, which is why one item ranks this high.
   - Mapped cluster: Data accuracy (1 item). Surface request: "The reports don't match what I see in Salesforce." Confidence: Low. One report, no detail on which numbers or how far off. `[REVIEW: severity is a judgment from one item; check support tickets before acting on it]`
   - Upstream questions:
     - Which reports and which fields disagree, and is the cause sync timing, field mapping or a calculation?
     - When users see a mismatch, what do they do next: report it, export and fix it by hand, or stop using the report?

3. **Insights are stuck inside the tool** (Severity: Medium, Frequency: High, 3 of 8 items)
   - Underlying problem: The people who need the numbers are often not in the product. PDF, Slack and mobile are three guesses at the same need: getting an answer in front of someone else, or in front of yourself when you are away from your desk.
   - Mapped cluster: Sharing and access outside the app (3 items). Surface requests: PDF export, Slack integration, a mobile app. Confidence: Medium. The grouping is an interpretation; each could also be a stand-alone want.
   - Upstream questions:
     - Who is the report for when someone asks for a PDF or a Slack post, and what does that person do with it?
     - What do users want to check on a phone: a full dashboard, or one number and an alert?

4. **Enterprise buying requirement** (Severity: Low for daily use, unknown for revenue, 1 of 8 items)
   - Underlying problem: SSO is rarely a user pain. It is usually a security or procurement condition, so the real question is whether it is blocking deals or renewals.
   - Mapped cluster: Access and security (1 item). Surface request: "We need SSO." Confidence: Low.
   - Upstream questions:
     - Who is asking: a user, an IT team or a buyer in an open deal?
     - Has any deal or renewal stalled on a security review?

**What This Feedback Does NOT Tell You:**

- Who said it. There is no segment, role, plan or account size attached, so 8 items could be 8 customers or 2 loud ones out of 200.
- How much it matters. Nothing here shows how often each problem happens or what it costs the customer, and people who stopped using the product are not in the sample at all.
- What they were trying to do. Every item is a request or a complaint about the tool, not a description of the task behind it.

**Recommended Next Steps:**

1. Pull the support tickets and sync logs behind the Salesforce mismatch this week. If the numbers are wrong, that outranks everything else here.
2. Interview 5 revenue ops users about their daily workflow, with theme 1 and theme 3 as the focus. Ask them to walk through the last time each problem happened.
3. Check product usage data for theme 1: page load times, abandoned edits, and how often users make the same edit many times in a row.
4. Ask sales and customer success whether SSO has come up in any deal or renewal. Deprioritize it for the product team until it has.
5. Hold PDF, Slack and mobile as separate roadmap items until the interviews show whether they are one need or three.
