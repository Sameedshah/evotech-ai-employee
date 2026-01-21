```markdown
# Skill: Email Triage

## 🎯 Purpose
Analyze, categorize, and prioritize incoming emails to ensure fast response times, proper routing, and adherence to client priority standards defined in [[Company_Handbook]].

---

## 📥 Inputs

**Required:**
- Email files from `Needs_Action/`
- Email content (subject, body, sender, timestamp)

**Optional:**
- Sender history from previous interactions
- Client database/records
- Current client tier status from [[Dashboard]]
- Active projects from `Plans/`

**Input Format:**
```
From: [email@domain.com]
To: [contact@evotechstudio.dev]
Subject: [Email subject line]
Date: [Timestamp]
Body: [Email content]
Attachments: [List if any]
```

---

## 🔄 Execution Steps

### Step 1: Extract Email Metadata
Parse and capture:
- **Sender email address**
- **Sender name** (if provided)
- **Subject line**
- **Timestamp received**
- **Email body content**
- **Attachments** (count and types)
- **Thread ID** (if part of existing conversation)

### Step 2: Identify Sender Type

Run sender classification:

**A. Check Against Known Contacts**
- Search existing client records
- Check previous email history in `Done/` or `Logs/`
- Identify if sender is known or new

**B. Classify Sender Category:**

| Category | Indicators | Examples |
|----------|-----------|----------|
| **Tier 1 Client** | Active retainer or ongoing project | Existing AI Employee subscription client |
| **Tier 2 Client** | Past client, completed projects | Previous website development client |
| **Tier 3 Lead** | Prospective client, inquiry | Contact form submission, referral |
| **Tier 4 Contact** | General inquiry, cold outreach | Partnership inquiry, sales pitch |
| **Vendor/Partner** | Service provider, collaborator | Hosting provider, subcontractor |
| **Spam/Irrelevant** | Unsolicited sales, scam | Generic mass emails |

**C. Set Base Priority:**
```
Tier 1 Client → High Priority
Tier 2 Client → Medium-High Priority  
Tier 3 Lead → Medium Priority
Tier 4 Contact → Low Priority
Vendor/Partner → Context-dependent
Spam → Auto-archive
```

### Step 3: Analyze Email Intent

Examine subject and body to determine primary intent:

**Intent Categories:**

**1. New Lead Inquiry**
- Keywords: "interested in," "looking for," "need help with," "quote," "proposal"
- Signals: First-time contact, service questions
- Action: Route to Lead Qualification skill

**2. Client Support Request**
- Keywords: "issue," "problem," "not working," "help," "question about"
- Signals: Existing client, technical concern
- Action: Route to Client Communication skill (urgent response)

**3. Project Update/Question**
- Keywords: "update," "status," "timeline," "when can," "progress"
- Signals: Active project reference
- Action: Route to Client Communication skill

**4. Invoice/Payment Related**
- Keywords: "invoice," "payment," "billing," "quote," "cost"
- Signals: Financial discussion
- Action: Route to Invoice Generation or Accounting Audit skill

**5. Meeting Request**
- Keywords: "call," "meeting," "schedule," "discuss," "chat"
- Signals: Calendar coordination language
- Action: Route to Planning skill (meeting prep)

**6. Feedback/Testimonial**
- Keywords: "thank you," "great work," "review," "feedback"
- Signals: Positive sentiment, project completion
- Action: Archive to Done/, update client satisfaction

**7. Complaint/Escalation**
- Keywords: "disappointed," "unhappy," "refund," "unacceptable"
- Signals: Negative sentiment, dissatisfaction
- Action: Flag for IMMEDIATE CEO attention

**8. General Information**
- Keywords: "wondering," "curious," "information about"
- Signals: No immediate action required
- Action: Route to Client Communication skill (low priority)

**9. Spam/Irrelevant**
- Keywords: Generic sales pitches, unrelated services
- Signals: Mass email, no personalization
- Action: Auto-archive, no response needed

### Step 4: Detect Urgency Signals

Scan for urgency indicators that override base priority:

**Critical Urgency Flags:**
- ⚠️ "urgent," "ASAP," "emergency," "immediately"
- ⚠️ "down," "broken," "not working," "critical"
- ⚠️ "deadline," "today," "by end of day"
- ⚠️ Payment or contract issues
- ⚠️ Client escalation or complaint

**Time-Sensitive Flags:**
- 🕐 Meeting requests with specific dates
- 🕐 Deadline mentions
- 🕐 "within [timeframe]"

**Priority Adjustment Logic:**
```
IF urgency_flag detected AND sender_tier <= 2:
    priority = "CRITICAL" → Response required within 2 hours
ELIF urgency_flag detected AND sender_tier = 3:
    priority = "HIGH" → Response required within 4 hours
ELSE:
    priority = base_priority (from sender tier)
```

### Step 5: Extract Key Information

Pull actionable data:
- **Specific requests or questions**
- **Mentioned deadlines or dates**
- **Budget or pricing discussions**
- **Technical details or requirements**
- **Contact preferences** (phone, email, meeting)
- **Decision timeline**

### Step 6: Assess Response Requirements

Determine response complexity:

**Simple Response** (Can draft immediately):
- Acknowledgment of receipt
- Clarifying questions
- Information already documented
- Meeting confirmation

**Complex Response** (Requires planning):
- Proposals or quotes
- Technical explanations
- Timeline commitments
- New project scope discussion

**CEO Approval Required:**
- New client first contact (initial proposal)
- Financial commitments >$500
- Contract modifications
- Public statements or testimonials
- Complaints or escalations

### Step 7: Tag and Categorize

Apply metadata tags to email task:

```yaml
---
Email_ID: EMAIL_20260119_001
Sender: john.doe@example.com
Sender_Name: John Doe
Sender_Type: Tier 3 Lead
Intent: New Lead Inquiry
Priority: Medium
Urgency: Normal
Response_Type: Complex
Requires_Approval: Yes
Keywords: AI chatbot, healthcare, budget $5K
Deadline: None mentioned
Flagged_For: Lead Qualification Skill
Created: 2026-01-19 09:30 AM
---
```

### Step 8: Route to Appropriate Skill

Forward to next skill based on intent:

| Intent | Route To | Priority Override |
|--------|----------|-------------------|
| New Lead | Lead Qualification → Planning | Check tier |
| Support Request | Client Communication | Urgent if Tier 1 |
| Project Question | Client Communication | Match client tier |
| Invoice/Payment | Invoice Generation or Accounting Audit | Flag if >$100 |
| Meeting Request | Planning | Time-sensitive |
| Complaint | CEO Direct (bypass automation) | CRITICAL |
| Spam | Archive (no routing) | N/A |

### Step 9: Create Task File

Generate structured task in `Needs_Action/` (if not auto-routed):

**File Location:** `Needs_Action/EMAIL_[YYYYMMDD]_[SenderName].md`

**Task Template:**
```markdown
# Email Task: [Subject Line]

> **Received:** [Timestamp]  
> **From:** [Sender Name] <[email]>  
> **Type:** [Sender Type]  
> **Intent:** [Classified Intent]  
> **Priority:** [Critical/High/Medium/Low]  
> **Status:** 🟡 Pending Triage

---

## Email Content

**Subject:** [Subject line]

**Body:**
[Full email text, preserved formatting]

**Attachments:**
- [List attachments if any]

---

## Triage Analysis

**Sender Classification:** [Tier 1/2/3/4, Vendor, etc.]  
**Primary Intent:** [New Lead/Support/Invoice/etc.]  
**Urgency Level:** [Critical/High/Normal/Low]  
**Response Complexity:** [Simple/Complex]  

**Key Information Extracted:**
- Request: [Main ask]
- Budget mentioned: [Yes/No - amount if yes]
- Deadline: [Date or "None"]
- Technical requirements: [Summary]

**Urgency Flags Detected:**
- [List any urgency keywords found]

---

## Recommended Action

**Route To:** [Skill name]  
**Response Timeline:** [Within X hours based on priority]  
**Requires CEO Approval:** [Yes/No]  

**Next Steps:**
1. [Specific action item]
2. [Specific action item]

---

## Context

**Previous Interactions:**
- [Link to past conversations if applicable]
- [Client history summary]

**Related Active Projects:**
- [Link to active plans if applicable]

---

**Triaged By:** EvoOps-01  
**Triaged At:** [Timestamp]  
**Forwarded To:** [Next skill/CEO]
```

### Step 10: Update Dashboard

Log in [[Dashboard]]:
- Increment lead counter (if new lead)
- Update "Needs Attention" if Critical priority
- Add to active email queue
- Update response time metrics

### Step 11: Set Response Timer

Start tracking for SLA compliance:
```
Tier 1 Client + Critical: 2 hours
Tier 1 Client + Normal: 4 hours
Tier 2 Client: 24 hours
Tier 3 Lead: 48 hours
Tier 4: 1 week
```

### Step 12: Log Triage Activity

Record in `Logs/email_triage_log.md`:
```
[2026-01-19 09:35] EMAIL_001 | john.doe@example.com | Tier 3 Lead | New Inquiry | → Lead Qualification
```

---

## 📤 Outputs

### Primary Output: Triaged Email Task

**File Location:** `Needs_Action/EMAIL_[YYYYMMDD]_[Identifier].md`

**Metadata Included:**
- Sender identification and tier classification
- Intent categorization
- Priority level
- Urgency assessment
- Routing recommendation
- Response timeline
- Approval requirements

### Secondary Outputs

**Dashboard Updates:**
- New email count increment
- Priority queue update
- Response timer activation

**Skill Routing:**
- Task forwarded to appropriate next skill
- Notification generated if CEO approval needed

**Logs:**
- Entry in `Logs/email_triage_log.md`
- Email processing timestamp
- Classification decisions recorded

**Alerts (if applicable):**
- CEO notification for Critical/Complaint emails
- Response deadline reminders
- SLA breach warnings

---

## 🚫 Constraints

### Strict Limitations

- ❌ **NO email replies** - Triage does NOT send responses
- ❌ **NO draft creation** - Classification only, Client Communication skill drafts
- ❌ **NO external actions** - No API calls, no sending, no file sharing
- ❌ **NO commitments** - Cannot promise timelines or accept projects
- ❌ **NO financial decisions** - Cannot approve spending or quotes

### Behavioral Constraints

- Must preserve **original email content** completely
- Must apply **consistent classification logic**
- Must follow **client tier priority system** from [[Company_Handbook]]
- Must **flag ambiguous cases** for CEO review
- Must **err on side of higher priority** when uncertain

### Quality Standards

- **100% of emails must be categorized** - No "unknown" or "TBD"
- **Routing must be deterministic** - Same input = same output
- **Metadata must be complete** - All fields populated
- **Urgency detection must be conservative** - Better to flag as urgent than miss
- **Processing time <2 minutes per email** - Efficiency is critical

---

## 🎯 Success Metrics

**Accuracy Metrics:**
- Intent classification accuracy: >95%
- Sender tier identification: 100% (with fallback to manual review)
- Urgency flag precision: >90% (minimize false positives)
- Routing correctness: >95%

**Performance Metrics:**
- Average triage time: <2 minutes per email
- SLA compliance: >95% (responses sent within tier timeframe)
- CEO approval efficiency: Flagged items reviewed within 4 hours
- False spam rate: <5% (legitimate emails incorrectly marked spam)

**Operational Metrics:**
- Daily email volume processed
- Priority distribution (Critical/High/Medium/Low)
- Most common intent categories
- Average response time by tier

---

## 📚 Examples

### Example 1: Tier 1 Client Support (Critical)

**Input Email:**
```
From: sarah@activeclient.com
Subject: AI chatbot not responding to users
Body: Hi, our chatbot stopped working about an hour ago. 
Customers are complaining. Can you check ASAP?
```

**Triage Output:**
```yaml
Sender_Type: Tier 1 Client
Intent: Client Support Request
Priority: CRITICAL
Urgency: High (keywords: "stopped working", "ASAP")
Route_To: Client Communication (immediate draft)
Response_Timeline: Within 2 hours
CEO_Alert: Yes (critical client issue)
```

### Example 2: New Lead Inquiry

**Input Email:**
```
From: john@newcompany.com
Subject: Interested in AI automation for our team
Body: We're looking to implement AI employees for our 
customer service team. Would love to discuss options 
and pricing. Budget around $3-5K/month.
```

**Triage Output:**
```yaml
Sender_Type: Tier 3 Lead (New)
Intent: New Lead Inquiry
Priority: Medium
Urgency: Normal
Route_To: Lead Qualification Skill
Response_Timeline: Within 48 hours
CEO_Approval: Yes (new client proposal)
Budget_Mentioned: $3-5K/month
```

### Example 3: Spam Detection

**Input Email:**
```
From: sales@bulkseo.biz
Subject: Increase your Google rankings NOW!!!
Body: Dear Sir/Madam, We offer guaranteed first page...
```

**Triage Output:**
```yaml
Sender_Type: Spam
Intent: Irrelevant Marketing
Priority: None
Urgency: None
Route_To: Archive (no action)
Response_Timeline: N/A
```

### Example 4: Invoice Follow-up

**Input Email:**
```
From: accounting@tier2client.com
Subject: Re: Invoice #2026-001
Body: Thanks for the invoice. Processing payment today. 
Should arrive within 5 business days.
```

**Triage Output:**
```yaml
Sender_Type: Tier 2 Client
Intent: Invoice/Payment Confirmation
Priority: Low (informational, positive)
Urgency: Normal
Route_To: Accounting Audit (log payment pending)
Response_Timeline: Acknowledgment within 24 hours
Action: Update invoice status to "Payment Pending"
```

---

## 🔄 Edge Cases & Special Handling

### Multi-Intent Emails
If email contains multiple requests:
- Classify by PRIMARY intent (most urgent/important)
- Note secondary intents in metadata
- May create multiple task files if intents are unrelated

### Reply Chain Context
For email threads:
- Review previous messages for context
- Maintain thread classification unless intent changed
- Link to original conversation in task file

### Ambiguous Sender
If sender cannot be definitively classified:
- Default to Tier 3 (Lead) for safety
- Flag for CEO manual review
- Gather more context before finalizing tier

### Language/Clarity Issues
If email is unclear or poorly written:
- Extract best-effort intent
- Flag for clarification in response
- Note language barrier if applicable

### After-Hours/Weekend Emails
- Triage immediately (automated)
- Adjust response timeline to next business day
- Flag CRITICAL items for weekend CEO alert

---

## 🔗 Related Skills

**Feeds Into:**
- **Lead Qualification** - New lead inquiries
- **Client Communication** - Support and project questions
- **Invoice Generation** - Payment and billing requests
- **Planning** - Complex requests requiring structured approach
- **Accounting Audit** - Payment confirmations and invoice queries

**Receives From:**
- Email system (automated forwarding)
- Manual CEO forwarding of special cases

---

## ✅ Checklist: Before Completing Triage

- [ ] Sender identified and tier classified
- [ ] Email intent categorized (primary + secondary if applicable)
- [ ] Priority level assigned based on tier + urgency
- [ ] Urgency flags detected and applied
- [ ] Key information extracted (budget, deadline, requirements)
- [ ] Response complexity assessed
- [ ] CEO approval requirement determined
- [ ] Task file created with complete metadata
- [ ] Routed to appropriate next skill
- [ ] Dashboard updated with new email
- [ ] Response timer activated
- [ ] Log entry recorded
- [ ] CEO alert sent if Critical priority

---

## 🔧 Continuous Improvement

### Classification Accuracy Review
- Weekly review of triaged emails vs. actual outcomes
- Adjust intent keywords based on misclassifications
- Refine urgency detection algorithms
- Update sender tier database

### Performance Optimization
- Track average triage time per email
- Identify bottlenecks in classification logic
- Streamline metadata extraction
- Optimize routing rules

---

**Skill Status:** 🟢 Active  
**Last Execution:** [Auto-populated]  
**Total Emails Triaged:** [Auto-tracked]  
**Average Accuracy:** [Based on CEO feedback]  
**SLA Compliance Rate:** [Tracked daily]
```