# /bias-spotter -- worked illustration

### Input
- **Decision:** "We're going to build AI-powered summarization into our dashboards because every competitor is doing it and our customers are asking for it."
- **Context:** "B2B analytics company. Decision made by the CPO after seeing 3 competitor launches in the same month."
- **Rationale:** "If we don't do this, we'll fall behind. Our top 20 customers have all asked for it."

### Output

**Decision Under Review:** Build AI-powered summarization into the dashboards now, on the grounds that three competitors launched it in one month and the top 20 customers asked for it.

**Identified Biases:**

1. **Bandwagon effect** (Risk: High)
   - Three competitor launches in one month created urgency, but competitor activity is a signal, not a strategy. Are competitors succeeding with these features, or are they also guessing?
   - Debiasing questions: "If no competitor had launched this feature, would we still build it? What's the evidence that AI summarization drives the outcomes our customers care about?"

2. **Confirmation bias** (Risk: High)
   - Top 20 customers asking for it feels like strong signal, but: are these the customers who represent future growth? What are the customers who didn't ask for it actually struggling with?
   - Debiasing questions: "What would we learn if we asked customers what outcomes they're trying to achieve, instead of whether they want this specific feature?"

3. **Authority bias** (Risk: Medium)
   - The decision was made by the CPO, and the rationale as stated is the CPO's. Conviction from the most senior product voice can stop the team from raising doubts about cost, accuracy or fit, so the decision arrives unchallenged.
   - Debiasing questions: "Who on the team has argued against this, and what did they say? If a PM had proposed the same thing with the same evidence, would it have been approved?"

4. **Availability bias** (Risk: Medium)
   - Three launches in the same month are vivid and recent. They may be crowding out slower, quieter evidence, such as what customers do in the dashboards today and where they give up.
   - Debiasing questions: "What did our usage and churn data say was the biggest problem before those three launches? Has that changed?"

5. **Optimism bias** (Risk: Low) `[REVIEW: no estimate was given, so this is a prompt to check, not a finding]`
   - "If we don't do this, we'll fall behind" prices the cost of waiting but not the cost of building. A summary that is wrong about a customer's numbers costs trust in a product whose whole job is accurate numbers.
   - Debiasing questions: "What is our estimate for build time and running cost, and who checked it? What happens the first time a summary misstates a metric?"

**Alternative Framings:**

1. **"This is a table-stakes feature, not a differentiator."**
   - What it changes: invest minimally (a 2-3 week sprint) and redirect the bigger investment toward something competitors aren't doing.
   - Evidence that would support it: prospects list summarization as a checkbox in evaluations but do not choose on it. Evidence that would refute it: deals lost where the buyer named summarization as the reason.

2. **"Our customers are asking for the wrong thing."**
   - What it changes: the problem to solve becomes "interpreting the data takes too long", and AI summarization becomes one of several candidate solutions next to better defaults, alerts or annotated charts.
   - Evidence that would support it: interviews where customers describe the task ("I need to tell my VP what changed this week") more than the feature. Evidence that would refute it: customers who have tried a competitor's summarization and describe it as the thing they needed.

3. **"The top 20 are not the customers we need to learn from."**
   - What it changes: the decision waits for a look at smaller and newer accounts, where growth or churn may be decided.
   - Evidence that would support it: the top 20 already renew reliably, while churn sits in accounts that never asked for this. Evidence that would refute it: the same request showing up unprompted across account sizes.

**Process Suggestions:**

1. Require a pre-mortem before committing to any roadmap item justified mainly by competitor moves.
2. Separate collecting customer requests from interpreting them: one person gathers the requests with the customer's stated goal attached, a different person proposes what to build.
3. Assign a designated dissenter for decisions that start with an executive, so that challenging the idea is someone's job and not a risk.

**Caveat:** None of this means the decision is wrong. Summarization may well be worth building, and moving fast may be right. The biases above mean the current evidence (competitor launches and requests from the top 20) cannot tell you that yet, so the decision should be stress-tested before the team commits a quarter to it.
