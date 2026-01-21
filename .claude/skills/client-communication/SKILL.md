---
name: client-communication
description: |
  Drafts professional, compliant client communications with structured workflows, ensures CEO approvals where needed, and crafts brand-consistent responses that maintain strong client relationships.
  This skill should be used when creating email drafts, responses, or communications to clients, requiring structured drafting, approval routing, and quality verification to adhere to company standards.
---

# Skill: Client Communication

## 🎯 Purpose
Draft professional, brand-consistent client communications that align with EvoTech Studio standards, require appropriate approvals, and maintain strong client relationships through clear, timely, and helpful responses.

---

## 📥 Inputs

**Required:**
- Approved plan from `Plans/` OR
- Triaged email from `Needs_Action/`
- [[Company_Handbook]] - Tone and communication standards
- Client tier information from [[Dashboard]]

**Optional:**
- Previous communication history from `Done/` or `Logs/`
- Active project details from `Plans/`
- Client preferences or notes
- Related invoices from `Accounting/`
- Technical documentation or project files

**Input Context Required:**
```yaml
Communication_Type: [Response/Update/Follow-up/Proposal/Clarification]
Client_Name: [Name]
Client_Tier: [1/2/3/4]
Original_Message: [If responding to email]
Plan_Reference: [Link to plan if executing planned communication]
Urgency: [Critical/High/Medium/Low]
Approval_Level: [CEO/Auto-approved]
```

---

## 🔄 Execution Steps

### Step 1: Gather Context and Requirements

**A. Review Source Material**
- Read approved plan (if executing from plan)
- Read original email/message (if responding)
- Check communication history with this client
- Identify specific questions or requests to address

**B. Determine Communication Type**

| Type | When to Use | Approval Required |
|------|-------------|-------------------|
| **Acknowledgment** | Receipt confirmation | Auto |
| **Clarification Request** | Need more info from client | Auto (if existing client) |
| **Project Update** | Progress report | Auto |
| **Technical Response** | Answer technical questions | Auto |
| **Timeline Commitment** | Delivery date promise | CEO Approval Required |
| **Proposal/Quote** | New work, pricing | CEO Approval Required |
| **First Contact** | Initial response to new lead | CEO Approval Required |
| **Problem Resolution** | Issue explanation, apology | CEO Review Required |
| **Scope Change** | Project adjustment discussion | CEO Approval Required |
| **Payment Request** | Invoice or payment reminder | Auto |

**C. Identify Tone Requirements**

Reference [[Company_Handbook]] tone guidelines: professional, approachable, clear, friendly, no slang or emojis.

**D. Check Client Tier Priority**

Adjust formality and detail level:
- **Tier 1:** Detailed, proactive, high-touch
- **Tier 2:** Professional, warm, efficient  
- **Tier 3:** Helpful, informative
- **Tier 4:** Polite, brief

### Step 2: Structure the Response

**Standard Email Structure:**

```
1. Greeting (personalized)
2. Acknowledgment (if responding)
3. Main Content
4. Action Items
5. Closing
6. Signature
```

### Step 3: Draft Opening Section

**A. Personalized Greeting**
```
Hi [FirstName],
```

**B. Acknowledgment (if replying)**

Choose appropriate: "Thanks for reaching out!", "Thanks for bringing this to my attention.", etc.

### Step 4: Draft Main Content

**A. Answer Questions Directly**
Direct answer first, then supporting details.

**B. Provide Project Updates**
Structure: Completed, In Progress, Next Steps, Timeline Status.

**C. Present Proposals/Quotes**
Clear format with deliverables, timeline, investment.

**D. Address Technical Issues**
Acknowledge, explain, describe fix, confirm resolution.

### Step 5: Draft Action Items Section

Make next steps clear:

**Format:**
```
**Next Steps:**
1. [Action] by [When]
```

### Step 6: Draft Professional Closing

Closing examples: "Let me know if you have any questions!", "Looking forward to your thoughts."

**Signature:**
```
Best regards,
[Name/Role]
EvoTech Studio
```

### Step 7: Apply Quality Checks

Verify tone, content, compliance, structure.

### Step 8: Determine Approval Requirement

**Auto-Approved:** Routine updates, acknowledgments,clarifications, reminders.

**CEO Required:** First contact, pricing, timelines, scope changes, apologies.

### Step 9: Add Draft Metadata

Tag with processing information.

### Step 10: Create Draft Document

**File Location:** `Pending_Approval/COMM_[YYYYMMDD]_[ClientName]_[Type].md`

### Step 11: Create Approval Notification

If CEO approval required, generate notification.

### Step 12: Update Tracking Systems

Dashboard, logs, reminders.

---

## 📤 Outputs

### Primary Output: Communication Draft

**File Location:** `Pending_Approval/COMM_[YYYYMMDD]_[ClientName]_[Type].md`

### Secondary Outputs
- CEO notification
- Dashboard updates
- Process logs

---

## 🚫 Constraints

### Absolute Prohibitions
- ❌ **NEVER send emails directly**
- ❌ **NO timeline promises** without CEO approval
- ❌ **NO pricing commitments** >$100 without CEO approval
- ❌ **NO sharing credentials**
- ❌ **NO false urgency**
- ❌ **NO unauthorized commitments**

### Behavioral Standards
- Always draft-first
- Follow tone standards
- Be specific, not vague
- Under-promise, over-deliver
- Admit uncertainty

### Quality Guardrails
- Max 250 words for routine emails
- Every email must have clear next step
- No more than 2-3 questions per email

---

## 🎯 Success Metrics

- CEO approval rate: >90%
- Client satisfaction: >4.5/5
- Compliance: 100%
- Efficiency: <15 minutes draft time

---

## 🔄 Special Scenarios

- Client Unhappy: Acknowledge, apologize, fix
- Scope Creep: Offer to quote addition
- After-Hours: Set expectations
- Discount Request: Escalate to CEO
- Unclear Message: Ask specific questions

---

## 🔗 Related Skills

**Receives From:** Email Triage, Planning, Lead Qualification

**Feeds To:** CEO, Accounting Audit, Logs

---

## ✅ Pre-Send Checklist

- All questions answered
- Tone compliant
- No grammar errors
- No jargon
- Specific details
- Proper structure
- Approval path correct

---

**Skill Status:** 🟢 Active
**Last Execution:** [Auto-populated]
**Total Drafts Created:** [Auto-tracked]
**CEO Approval Rate:** [Percentage]