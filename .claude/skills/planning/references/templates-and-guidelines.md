# Plan Templates

## Simple Task Template (Examples)
Use for tasks <2 hours requiring basic checklist:

```markdown
# Plan: [Task Name]

> **Created:** [Date]  
> **Type:** [Lead/Project/etc]  
> **Priority:** [High/Medium/Low]  
> **Status:** 🟢 Approved (Simple tasks auto-approved)  
> **Estimated Duration:** [X hours]  
> **Client Tier:** [N/A or tier]

## Overview
[1-2 sentence summary]

## Success Criteria
- [ ] Task completed according to requirements
- [ ] Quality standards met
- [ ] No follow-up issues reported

## Execution Steps
- [ ] Step 1: [Action] → Deliverable: [Output] → Time: [X hours]
- [ ] Step 2: [Action] → Deliverable: [Output] → Time: [X hours]

## Resources Required
- [List minimal tools needed]

## Notes
[Schedule next action if needed]
```

## Complex Task Template (Examples)
Use for tasks >10 hours requiring full project management:

```markdown
# Plan: [Task Name]

> **Created:** [Date]  
> **Type:** [Lead/Project/Invoice/Support/Follow-up/Internal/Strategic]  
> **Priority:** [High/Medium/Low]  
> **Status:** 🟡 Pending Approval  
> **Estimated Duration:** [X hours/days]  
> **Client Tier:** [1/2/3/4]

## Overview
[2-3 sentence summary of scope and objectives]

## Context
[Detailed background, previous interactions, project history]

## Success Criteria
- [ ] [Measurable outcome 1]
- [ ] [Measurable outcome 2]
- [ ] [Client acceptance criteria met]

## Execution Steps

### Phase 1: [Detailed phase name]
**Objective:** [Clear phase goal]  
**Duration:** [X hours/days]  
**Deliverables:** [Key outputs]

- [ ] **Research & Planning**  
  - Deliverable: Analysis report  
  - Time estimate: [X hours]  
  - Dependencies: None
  
- [ ] **Development/Implementation**  
  - Deliverable: Completed work product  
  - Time estimate: [X hours]  
  - Dependencies: Previous step

### Phase 2: [Next phase]
[Repeat phase structure]

## Approval Checkpoints
- ✋ **Financial Review:** Budget approval before purchasing
- ✋ **Scope Validation:** CEO approval for major requirements changes

## Timeline
| Milestone | Target Date | Status | Responsible |
|-----------|-------------|--------|-------------|
| Phase 1 Complete | [Date] | ⚪ Not Started | [Person] |
| Approval Checkpoint | [Date] | ⚪ Not Started | CEO |
| Phase 2 Complete | [Date] | ⚪ Not Started | [Person] |
| Final Delivery | [Date] | ⚪ Not Started | [Person] |

**Total Duration:** [X days/weeks]  
**Buffer Time:** [X days] (20% minimum - [estimated variance])

## Resources Required

**Tools & Access:**
- [Specific software/tools needed]
- [Credentials or permissions required]

**Information Needed:**
- [Client data/feedback required]
- [Research or documentation needed]

**Budget:**
- Estimated cost: $[amount]
- Approved: [Yes/No/Pending]

**Skills Required:**
- [Technical skills needed]
- [Industry knowledge]

## Risks & Mitigation

| Risk | Probability | Impact | Mitigation Strategy | Owner |
|------|-------------|--------|---------------------|-------|
| Scope creep | Medium | High | Define change request process upfront | [Person] |
| Client delays | High | Medium | Set clear response expectations | [Person] |
| Technical blockers | Low | High | Research alternatives in planning phase | [Person] |

## Related Documents
- Source Task: [[Needs_Action/TASK_[source]]]
- Client Info: [[Client_[name]]]
- Previous Work: [[Done/PROJECT_[reference]]]

## Notes
[Implementation notes, special considerations]

## Action Log
| Date | Action | By | Status |
|------|--------|----|----|
| [Date] | Plan created | AI Assistant | ✅ |
| [Date] | CEO approval | - | 🟡 |

**Next Action:** [Specific immediate task]  
**Assigned To:** [Person/CEO]  
**Due Date:** [Date]
```

## Task Classification Guidelines

### Lead Tasks
**Input:** New prospect contact (email, form, referral)  
**Typical Steps:**
1. Review contact information and request details
2. Assess qualification potential (budget, timeline, needs)
3. Research company/domain (if applicable)
4. Prepare initial response/email
5. Set follow-up reminder

**Approval Checkpoints:**
- ✋ Send first response to new lead (@CEO approval for outbound contact)

### Client Project Tasks
**Input:** New project request from existing client  
**Typical Steps:**
1. Clarify project scope, requirements, timeline
2. Assess technical feasibility and resource needs
3. Create detailed project proposal with phases
4. Define deliverables and success criteria
5. Request budget/approval

**Approval Checkpoints:**
- ✋ Financial commitment > $500
- ✋ New technology stack or significant scope
- ✋ Timeline exceeding 20 hours (major project)

### Invoice Tasks
**Input:** Request for new invoice/payment  
**Typical Steps:**
1. Verify completed work and billing rates
2. Calculate invoice amount and terms
3. Prepare invoice document with details
4. Send to client with payment instructions
5. Follow up on payment status

**Approval Checkpoints:**
- ✋ Non-standard payment terms
- ✋ Invoice amount > client's typical range

### Support Tasks
**Input:** Client issue or support request  
**Typical Steps:**
1. Analyze problem description and impact
2. Identify root cause and solution path
3. Develop fix or workaround
4. Test solution (if applicable)
5. Communicate resolution to client

**Approval Checkpoints:**
- ✋ Significant downtime or data loss
- ✋ Third-party support escalation

## Complexity Assessment Examples

### Simple (<2 hours)
- Responding to routine client email
- Creating basic documentation update
- Scheduling internal meeting
- Checking status of ongoing tasks

### Medium (2-10 hours)
- Writing a short proposal response
- Implementing approved feature request
- Creating marketing content
- Basic client site updates

### Complex (10-20 hours)
- Full website redesign proposal
- New client onboarding process
- System integration planning
- Content strategy development

### Major (>20 hours)
- End-to-end website development
- Complex application development
- Multi-month consulting engagement
- Enterprise system implementation

## Buffer Time Guidelines

**Rule:** Minimum 20% buffer for all plans

### Factors Increasing Buffer:
- First-time client/work
- New technology or tools
- High client interaction required
- External dependencies (third parties)
- Holiday periods affecting work

### Factors Allowing Reduced Buffer:
- Recurrent, identical tasks
- Well-documented processes
- Minimal client coordination
- Internal, low-risk changes

### Buffer Calculation Examples:
- 4-hour task: Add 1 hour (25%, exceeds minimum)
- 8-hour task: Add 2 hours (25%, exceeds minimum)
- 20-hour task: Add 4+ hours (20-25% minimum)

## Approval Checkpoint Patterns

### Always Flag for CEO Approval:
- New client first contact
- Financial commitment > $500
- Scope changes affecting timeline/budget
- Timeline extensions beyond original estimate
- Public-facing communications (PR, blog, social)
- Partnership or collaboration agreements
- Legal implications or contracts
- Major strategic decisions

### Never Need Approval:
- Internal operational tasks
- Standard billing for approved work
- Routine client communications
- Technical implementation of approved plans
- Documentation updates
- Quality assurance tasks

## Resource Estimation Guidelines

### Time Estimation Method:
1. Break task into smallest actionable steps
2. Estimate time for each step based on experience
3. Add 10-15% individual step buffer
4. Sum totals and add 20%+ project buffer
5. Round up to nearest 30 minutes

### Common Estimates:
- Email response: 15-30 minutes
- Proposal writing: 2-4 hours
- Code changes: 30 minutes - 4 hours (per complexity)
- Research: 1-3 hours
- Meetings/client calls: 1 hour (including prep/follow-up)
- Documentation: 30 minutes - 2 hours