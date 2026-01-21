# Email Intent Categories and Keywords

## Detailed Intent Analysis

Examine subject and body to determine primary intent:

### 1. New Lead Inquiry
**Keywords:** "interested in," "looking for," "need help with," "quote," "proposal," "pricing," "services," "budget," "timeline," "possibility," "opportunity," "explore," "discuss options," "learn more"
**Signals:** First-time contact, service/product questions, company size mentions, industry context
**Action:** Route to Lead Qualification skill
**Priority:** Medium (Tier 1-2), Low (Tier 3-4)

### 2. Client Support Request
**Keywords:** "issue," "problem," "not working," "help," "question about," "troubleshooting," "error," "bug," "fix," "support," "technical," "guidance," "assistance"
**Signals:** Existing client, technical concern, active service reference
**Action:** Route to Client Communication skill (urgent response)
**Priority:** High (Tier 1), Medium-High (Tier 2), Standard otherwise

### 3. Project Update/Question
**Keywords:** "update," "status," "timeline," "when can," "progress," "delivered," "completed," "next steps," "feedback on," "review," "revision," "changes"
**Signals:** Active project reference, deliverable mention
**Action:** Route to Client Communication skill
**Priority:** Based on client tier

### 4. Invoice/Payment Related
**Keywords:** "invoice," "payment," "billing," "quote," "cost," "fee," "paid," "receipt," "overdue," "refund," "credit," "adjustment," "billing question"
**Signals:** Financial discussion, amount mentions, payment terms
**Action:** Route to Invoice Generation or Accounting Audit skill
**Priority:** Medium-High if potential issue, Standard otherwise

### 5. Meeting Request
**Keywords:** "call," "meeting," "schedule," "discuss," "chat," "talk," "connect," "video call," "zoom," "calendar," "availability," "book time," "catch up"
**Signals:** Calendar coordination language, time preference mentions
**Action:** Route to Planning skill (meeting prep)
**Priority:** Time-sensitive

### 6. Feedback/Testimonial
**Keywords:** "thank you," "great work," "excellent," "amazing," "satisfied," "recommend," "testimonial," "review," "share experience," "appreciate," "impressed"
**Signals:** Positive sentiment, project completion, recommendation request
**Action:** Archive to Done/, update client satisfaction
**Priority:** Low (update only)

### 7. Complaint/Escalation
**Keywords:** "disappointed," "unhappy," "unacceptable," "dissatisfied," "complaint," "concern," "complaining," "frustrated," "refund," "escalate," "unsatisfied," "not happy"
**Signals:** Negative sentiment, dissatisfaction, urgency near complaint
**Action:** Flag for IMMEDIATE CEO attention
**Priority:** CRITICAL

### 8. General Information
**Keywords:** "wondering," "curious," "information about," "tell me about," "learn," "explain," "interested in," "question about," "inquiring"
**Signals:** No immediate action required, educational/factual questions
**Action:** Route to Client Communication skill (low priority)
**Priority:** Low

### 9. Spam/Irrelevant
**Keywords:** "guaranteed," "free," "discount," "offer," "best price," "limited time," "act now," "click here," "subscribe," "newsletter," "mass distribution"
**Signals:** Generic sales pitches, unrelated services, mass email appearance
**Action:** Auto-archive, no response needed
**Priority:** N/A

## Sender Classification Details

### Tier Definitions and Indicators

**Tier 1 Client (Highest Priority)**
- Active retainer or subscription client
- Ongoing projects or services
- Significant monthly revenue
- VIP/Emergency contacts available
- Strategic partnerships

**Tier 2 Client (High Priority)**
- Past client with completed projects
- Returning customer potential
- Good relationship history
- Multiple past interactions
- High likelihood of repeat business

**Tier 3 Lead (Medium Priority)**
- Prospective client, new inquiry
- Warm lead (referral, contact form)
- Budget and needs indicated
- Industry/company research required
- Conversion potential

**Tier 4 Contact (Low Priority)**
- Cold outreach, general inquiries
- No budget or timeline specified
- Broad partnership questions
- Marketing/unrelated contacts
- Low conversion probability

### Fallback Classification Rules

If sender database lookup fails:
- Check email domain against known client domains
- Analyze language sophistication (professional vs casual)
- Look for personalization vs mass email
- Default to Tier 3 (Lead) if ambiguous
- Flag for manual CEO review if critical business signal

## Urgency Detection Algorithm

### Critical Urgency Flags (Override to CRITICAL priority)
- Client impact keywords: down, broken, not working, emergency, critical failure
- Time urgency: "today", "immediately", "ASAP", "end of day", "deadline"
- Customer complaints: "customers are complaining", "impact on business"
- Financial pressure: "stopping payments", "contract breach"
- Escalation signals: "CEO", "management", "legal"

### Time-Sensitive Flags (Boost priority for scheduling)
- Specific date mentions: "by Friday", "next Tuesday"
- Relative timeframes: "within 24 hours", "by this week"
- Meeting coordination: "next available", "schedule for Wednesday"
- Project deadlines: "launch date", "go-live date"

### Context-Enhanced Urgency
- Combine sender tier with urgency signals
- Tier 1 + urgency = response within 1 hour
- Tier 2 + urgency = response within 2 hours
- Tier 3 + urgency = response within 8 hours