---
name: planning
description: |
  Convert incoming tasks, requests, and projects into clear, structured, actionable plans with defined steps, timelines, and approval checkpoints.
  This skill should be used when users need to break down tasks into detailed plans, assess complexity, identify resources, and create structured execution frameworks. Provides comprehensive planning workflows for various task types from simple to complex projects.
---

# Skill: Planning

## 🎯 Purpose
Convert incoming tasks, requests, and projects into clear, structured, actionable plans with defined steps, timelines, and approval checkpoints.

---

## 📥 Inputs

**Required:**
- Task files from `Needs_Action/`
- Task description or request details
- Available context from related documents

**Optional:**
- Client information from previous interactions
- Current workload status from [[Dashboard]]
- Related project history from `Done/`
- Budget constraints from [[Accounting/Rates]]

**Input Format:**
```
Task Title: [Clear description]
Source: [Client name/Internal/Lead]
Priority: [High/Medium/Low]
Context: [Any relevant background]
Deadline: [If specified]
```

---

## 🔄 Execution Steps

### Step 1: Read and Parse Task
- Locate task file in `Needs_Action/`
- Extract all key information
- Identify stakeholders involved
- Note any explicit deadlines or constraints

### Step 2: Classify Task Type
Determine task category:
- **New Lead** → Lead qualification and response plan
- **Client Project** → Project execution plan
- **Invoice Request** → Billing and payment plan
- **Support Request** → Support resolution plan
- **Follow-up** → Communication and check-in plan
- **Internal** → Operational improvement plan
- **Strategic** → Business development plan

### Step 3: Assess Scope and Complexity
Evaluate:
- Estimated time required (hours)
- Resources needed
- Dependencies on other tasks/people
- Risk factors
- Client tier (affects priority)

**Complexity Matrix:**
| Time Required | Complexity Level | Planning Depth |
|---------------|------------------|----------------|
| < 2 hours | Simple | Basic checklist |
| 2-10 hours | Medium | Detailed plan with milestones |
| 10-20 hours | Complex | Full project plan with phases |
| > 20 hours | Major Project | Requires CEO approval before planning |

### Step 4: Break Down Into Actionable Steps
Create sequential, deterministic steps:
- Each step should be completable in one session
- Steps must have clear success criteria
- Include specific deliverables for each step
- Identify dependencies between steps
- Estimate time for each step

**Template:**
```
## Phase 1: [Phase Name]
- [ ] Step 1: [Action] → Deliverable: [Output] → Time: [X hours]
- [ ] Step 2: [Action] → Deliverable: [Output] → Time: [X hours]
```

### Step 5: Identify Approval Checkpoints
Flag points requiring CEO approval:
- ✋ New client first contact
- ✋ Financial commitment > $500
- ✋ Scope changes
- ✋ Timeline extensions
- ✋ Public-facing communications
- ✋ Partnership or collaboration agreements

### Step 6: Define Success Criteria
Specify what "done" looks like:
- Measurable outcomes
- Quality standards
- Deliverable format
- Client acceptance criteria

### Step 7: Add Timeline and Milestones
- Estimate total duration
- Add buffer time (minimum 20%)
- Set milestone dates
- Include review/approval time
- Account for client response delays

### Step 8: List Required Resources
Document needs:
- Tools or software
- Information or access
- Third-party services
- Budget allocation
- Skill requirements

### Step 9: Identify Risks and Mitigation
Common risks:
- Scope creep → Mitigation: Clear change request process
- Client delays → Mitigation: Set response time expectations
- Technical blockers → Mitigation: Research alternatives upfront
- Payment delays → Mitigation: Clear payment terms in contract

### Step 10: Create Plan Document
Generate structured plan file in `Plans/` folder using template below.

### Step 11: Link Related Documents
Connect plan to:
- Source task in `Needs_Action/`
- Client information (if applicable)
- [[Company_Handbook]] for standards
- [[Accounting/Rates]] for pricing
- Previous similar projects in `Done/`

### Step 12: Move Source Task
- Move original task from `Needs_Action/` to `Plans/` (or archive)
- Update [[Dashboard]] with new active plan
- Set reminder for next action date

---

## 📤 Outputs

### Primary Output: Plan Document

**File Location:** `Plans/PLAN_[YYYYMMDD]_[TaskName].md`

**Naming Convention:**
- `PLAN_20260119_ClientWebsiteRevamp.md`
- `PLAN_20260119_LeadResponse_JohnDoe.md`
- `PLAN_20260119_InvoiceQ1Services.md`

**Plan Template:**
```markdown
# Plan: [Task Name]

> **Created:** [Date]  
> **Type:** [Lead/Project/Invoice/Support/Follow-up/Internal/Strategic]  
> **Priority:** [High/Medium/Low]  
> **Status:** 🟡 Pending Approval / 🟢 Approved / 🔵 In Progress  
> **Estimated Duration:** [X hours/days]  
> **Client Tier:** [1/2/3/4 or N/A]

---

## Overview
[2-3 sentence summary of what needs to be done and why]

## Context
[Relevant background information, previous interactions, or project history]

## Success Criteria
- [ ] [Measurable outcome 1]
- [ ] [Measurable outcome 2]
- [ ] [Measurable outcome 3]

---

## Execution Steps

### Phase 1: [Phase Name]
**Objective:** [What this phase achieves]  
**Duration:** [X hours/days]

- [ ] **Step 1:** [Action]  
  - Deliverable: [Output]
  - Time estimate: [X hours]
  - Dependencies: [None/Step X/External]
  
- [ ] **Step 2:** [Action]  
  - Deliverable: [Output]
  - Time estimate: [X hours]
  - Dependencies: [None/Step X/External]

### Phase 2: [Phase Name]
[Same structure as Phase 1]

---

## Approval Checkpoints

- ✋ **Checkpoint 1:** [Description] - [Before Step X]
- ✋ **Checkpoint 2:** [Description] - [Before Step Y]

---

## Timeline

| Milestone | Target Date | Status |
|-----------|-------------|--------|
| Phase 1 Complete | [Date] | ⚪ Not Started |
| Approval Checkpoint | [Date] | ⚪ Not Started |
| Phase 2 Complete | [Date] | ⚪ Not Started |
| Final Delivery | [Date] | ⚪ Not Started |

**Total Duration:** [X days/weeks]  
**Buffer Time:** [X days] (20% minimum)

---

## Resources Required

**Tools & Access:**
- [Tool/platform name]
- [Access credentials needed]

**Information Needed:**
- [Data/documentation required]
- [Client input required]

**Budget:**
- Estimated cost: $[amount]
- Approval status: [Pending/Approved]

---

## Risks & Mitigation

| Risk | Probability | Impact | Mitigation Strategy |
|------|-------------|--------|---------------------|
| [Risk description] | High/Med/Low | High/Med/Low | [How to prevent/handle] |

---

## Related Documents

- Source Task: [[Needs_Action/TASK_[name]]]
- Client Info: [Link if applicable]
- Previous Work: [[Done/PROJECT_[name]]]
- Rate Card: [[Accounting/Rates]]
- Standards: [[Company_Handbook]]

---

## Notes

[Any additional context, considerations, or special instructions]

---

## Action Log

| Date | Action | By | Status |
|------|--------|----|----|
| [Date] | Plan created | EvoOps-01 | ✅ |
| [Date] | Pending CEO approval | - | 🟡 |

---

**Next Action:** [Specific next step]  
**Assigned To:** [EvoOps-01/CEO/External]  
**Due Date:** [Date]
```

### Secondary Outputs
- Updated [[Dashboard]] status
- Notification for CEO approval (if required)
- Calendar events/reminders (if applicable)
- Log entry in `Logs/planning_activity.md`

---

## 🚫 Constraints

### Strict Limitations
- ❌ **NO execution of tasks** - Planning only, never implementation
- ❌ **NO external communications** - No emails, messages, or API calls
- ❌ **NO financial commitments** - Cannot approve spending or contracts
- ❌ **NO client promises** - Cannot commit to timelines without CEO approval
- ❌ **NO file modifications outside Plans/** - Don't edit source documents

### Behavioral Constraints
- Plans must be **realistic** - No optimistic timelines
- Plans must include **buffers** - Minimum 20% time buffer
- Plans must follow **Company Handbook** standards
- Plans must respect **client tier priority** system
- Plans requiring >20 hours must be **flagged for approval**

### Quality Standards
- All steps must be **actionable** (clear verb + clear output)
- All dependencies must be **explicit**
- All approval points must be **clearly marked** with ✋
- All estimates must be **justified** (based on similar past work or research)
- Plans must be **complete** (no TBDs or placeholders without approval)

---

## 🎯 Success Metrics

**Quality Indicators:**
- Plan completeness: 100% (no missing sections)
- Step clarity: All steps have clear deliverables
- Timeline accuracy: Within 20% of actual time taken
- Approval efficiency: Flagged items approved within 24 hours

**Performance Targets:**
- Time to create plan: <30 minutes for simple, <2 hours for complex
- CEO revision rate: <20% (plans approved without changes)
- Plan-to-execution alignment: >80%

---

## 📚 Examples

### Example 1: Simple Task (Lead Response)
**Input:** New lead inquiry from contact form  
**Output:** `PLAN_20260119_LeadResponse_AcmeCorp.md` with 5 steps, 2-hour estimate

### Example 2: Medium Complexity (Client Project)
**Input:** Website redesign request from existing client  
**Output:** `PLAN_20260119_WebsiteRedesign_ClientX.md` with 3 phases, 15-hour estimate, 2 approval checkpoints

### Example 3: Complex (New Product Development)
**Input:** Build AI chatbot for client operations  
**Output:** `PLAN_20260119_AIChatbot_ClientY.md` - Flagged for CEO approval (>20 hours)

---

## 🔄 Continuous Improvement

### Feedback Loop
After plan execution completes:
1. Compare estimated vs. actual time
2. Note any missed steps or dependencies
3. Update planning skill based on learnings
4. Refine estimates for similar future tasks

### Plan Template Updates
- Review quarterly for effectiveness
- Incorporate feedback from CEO
- Adapt to new service offerings
- Streamline based on usage patterns

---

## 🔗 Related Skills

- **Email Triage** → Feeds tasks into planning
- **Lead Qualification** → Provides context for lead-based plans
- **Client Communication** → Executes communication steps from plans
- **CEO Briefing** → Reports on active plans and progress

---

## ✅ Checklist: Before Finalizing Plan

- [ ] All required input information collected
- [ ] Task type correctly identified
- [ ] Scope and complexity assessed
- [ ] Steps are sequential and actionable
- [ ] Dependencies clearly identified
- [ ] Approval checkpoints marked with ✋
- [ ] Timeline includes 20%+ buffer
- [ ] Success criteria are measurable
- [ ] Risks identified with mitigation strategies
- [ ] Resources and budget documented
- [ ] Related documents linked
- [ ] File naming convention followed
- [ ] Plan saved to `Plans/` folder
- [ ] Dashboard updated
- [ ] Source task moved/archived
- [ ] CEO notified if approval required

---

**Skill Status:** 🟢 Active  
**Last Execution:** [Auto-populated]  
**Total Plans Created:** [Auto-tracked]  
**Average Plan Quality Score:** [Based on CEO feedback]