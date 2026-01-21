---
name: email-triage
description: |
  Analyzes, categorizes, and prioritizes incoming emails to ensure fast response times, proper routing, and adherence to client priority standards defined in company guidelines.
  This skill should be used when processing new email tasks to classify senders, detect intent, assess urgency, and route to appropriate next skills in the workflow. Provides structured triage framework for email management.
---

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
- New Lead Inquiry
- Client Support Request
- Project Update/Question
- Invoice/Payment Related
- Meeting Request
- Feedback/Testimonial
- Complaint/Escalation
- General Information
- Spam/Irrelevant

### Step 4: Detect Urgency Signals

Scan for urgency indicators that override base priority:

**Critical Urgency Flags:**
- ⚠️ "urgent," "ASAP," "emergency," "immediately"
- ⚠️ "down," "broken," "not working," "critical"
- ⚠️ "deadline," "today," "by end of day"
- ⚠️ Payment or contract issues
- ⚠️ Client escalation or complaint

### Step 5: Extract Key Information

Pull actionable data:
- Specific requests or questions
- Mentioned deadlines or dates
- Budget or pricing discussions
- Technical details or requirements
- Contact preferences
- Decision timeline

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

Apply metadata tags to email task.

### Step 8: Route to Appropriate Skill

Forward to next skill based on intent.

### Step 9: Create Task File

Generate structured task in `Needs_Action/`.

### Step 10: Update Dashboard

Log in [[Dashboard]].

### Step 11: Set Response Timer

Start tracking for SLA compliance.

### Step 12: Log Triage Activity

Record in `Logs/email_triage_log.md`.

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
- Dashboard updates
- Skill routing
- Logs
- Alerts (if applicable)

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

---

## 🔗 Related Skills

- Feeds into Lead Qualification, Client Communication, Invoice Generation, Planning, Accounting Audit

---

## ✅ Checklist: Before Completing Triage

- [ ] Sender identified and tier classified
- [ ] Email intent categorized
- [ ] Priority level assigned
- [ ] Urgency flags detected
- [ ] Key information extracted
- [ ] Response complexity assessed
- [ ] CEO approval requirement determined
- [ ] Task file created with metadata
- [ ] Routed to appropriate skill
- [ ] Dashboard updated
- [ ] Response timer activated
- [ ] Log entry recorded
- [ ] CEO alert if Critical

---

**Skill Status:** 🟢 Active
**Last Execution:** [Auto-populated]
**Total Emails Triaged:** [Auto-tracked]
**Average Accuracy:** [Based on CEO feedback]