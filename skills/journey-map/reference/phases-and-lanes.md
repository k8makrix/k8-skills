# Phases and lanes

## Default phases (Step 4)

| Stage | Focus |
|-------|-------|
| **Awareness** | How does the persona first encounter the product or need? |
| **Consideration** | What do they evaluate? What alternatives exist? |
| **Acquisition** | How do they sign up, purchase, or onboard? |
| **First Use** | First experience -- time to value, setup friction |
| **Ongoing Engagement** | Regular usage -- habit formation, feature adoption |
| **Retention / Renewal** | What keeps them? What triggers churn risk? |
| **Advocacy** | When and why do they recommend or expand? |

## Standard lanes (Step 5)

| Lane | What to capture |
|------|-----------------|
| **User goal** | What the user is trying to achieve in this phase |
| **Steps** | What the user actually does (actions, not features) |
| **Touchpoints** | Where the interaction happens (app, email, phone, in-person) |
| **Actions** | Specific behaviors and decisions |
| **Thoughts & Questions** | What is on their mind ("Is this worth my time?" "How do I...?") -- use their words from research where possible |
| **Emotional State** | How they feel (use a simple scale: positive / neutral / negative, with a one-word descriptor) |
| **Pain Points** | Friction, confusion, drop-off risks |
| **Opportunities** | How to improve the experience |

## AI touchpoints lane (Step 5a)

| Lane | What to capture |
|------|-----------------|
| **AI touchpoint** | Where does AI interact with the user in this phase? (Recommendation, content generation, scoring, chat, search, classification, or "none") |
| **AI role** | What is the AI doing? (Generating, recommending, classifying, personalizing, automating, assisting) |
| **User visibility** | Does the user know AI is involved? (Transparent, implicit, hidden) |
| **Trust requirement** | How much does the user need to trust the AI at this point? (Low -- convenience feature. Medium -- influences decisions. High -- affects health, money, or safety.) |
| **Failure impact** | What happens if the AI is wrong here? (Minor annoyance, wrong recommendation, missed diagnosis, financial error, safety risk) |
| **Fallback** | What happens if the AI is unavailable or wrong? (Human backup, manual process, degraded experience, feature unavailable) |

```
### AI Touchpoints -- (Phase name)

| AI touchpoint | Role | Visibility | Trust required | If wrong | Fallback |
|---------------|------|-----------|---------------|----------|----------|
| (touchpoint) | (role) | (transparent/implicit/hidden) | (low/medium/high) | (consequence) | (backup) |
```

## Service blueprint lanes (Step 5b)

| Lane | What to capture |
|------|-----------------|
| **Frontstage actions** | What the user sees and interacts with directly (UI, email, conversation) |
| **Line of visibility** | --- (separator -- everything below is invisible to the user) |
| **Backstage actions** | Staff actions, manual processes, internal handoffs that support the frontstage |
| **Support processes** | Systems, databases, third-party services, automated workflows that enable backstage actions |
| **Physical evidence** | Tangible artifacts the user receives or interacts with (receipts, notifications, reports, documents) |

```
### Service Blueprint -- (Phase name)

| Lane | Details |
|------|---------|
| **User actions** | (What the user does) |
| **Frontstage** | (Visible touchpoints -- UI screens, emails, chat messages) |
| --- LINE OF VISIBILITY --- | |
| **Backstage** | (Staff actions -- support agent reviews request, ops team processes order) |
| **Support processes** | (Systems -- payment gateway, CRM update, notification service, database write) |
| **Physical evidence** | (Artifacts -- confirmation email, invoice PDF, shipping label) |
```
