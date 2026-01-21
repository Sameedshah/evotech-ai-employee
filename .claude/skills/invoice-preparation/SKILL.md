---
name: invoice-preparation
description: |
  Prepares structured invoice data for Odoo ERP creation by calculating billable amounts, organizing line items, and applying appropriate taxes without direct system interaction.
  This skill should be used when billing clients for completed work, calculating amounts from approved plans, and creating Odoo-ready invoice drafts that require CEO approval before entry.
---

# Skill: Invoice Preparation (Odoo)

## 🎯 Purpose
Prepare structured invoice data for creation in Odoo ERP without direct system interaction.

---

## 📥 Inputs

**Required:**
- Client billing request
- Approved plan from `Plans/`
- /Accounting/Rates.md for pricing reference

**Optional:**
- Project completion documentation
- Client-specific pricing agreements
- Tax exemption certificates
- Previous invoices for recurring services

---

## 🔄 Execution Steps

### Step 1: Identify Client
- Extract client name and billing contact
- Verify client record exists in system
- Check for special billing terms or discounts

### Step 2: Identify Service(s)
- Review approved plan for deliverables completed
- Identify service category (development, consultation, maintenance)
- Note any custom pricing or volume discounts

### Step 3: Calculate Billable Amount
- Apply rates from /Accounting/Rates.md
- Calculate based on time, deliverables, or fixed pricing
- Add any applicable fees or adjustments

### Step 4: Prepare Invoice Line Items
- Structure services as discrete line items
- Include descriptions, quantities, unit prices
- Group by service type if needed

### Step 5: Mark Tax Applicability
- Determine VAT/Sales tax requirements by client location
- Note any tax exemptions or special rates
- Calculate tax amounts separately

### Step 6: Create Odoo-Ready Invoice Draft
- Format data for Odoo import requirements
- Include all required fields (client ID, dates, items, taxes)
- Generate approval-ready draft file

---

## 📤 Outputs

- `/Pending_Approval/ODOO_INVOICE_<client>.md`

---

## 🚫 Constraints

- Do NOT create invoices directly
- Do NOT interact with Odoo
- Approval required before ERP entry

---

## ⚙️ Special Considerations

**Tax Handling:**
- Default to standard rates
- Flag international clients for special review
- Document tax exemption basis

**Approval Threshold:**
- CEO approval for invoices >$5,000
- Auto-approval for standard recurring bills < threshold

**Error Prevention:**
- Double-check client name and ID match
- Verify amounts against approved plans
- Confirm service completion before billing

---

## 🔗 Related Skills

- Receives from Planning (work completion)
- Feeds to CEO Approval for >$5K invoices
- Works with Accounting Audit for reconciliation

---

## ✅ Checklist

- [ ] Client correctly identified
- [ ] Services match approved work
- [ ] Amounts calculate from rates correctly
- [ ] Line items properly structured
- [ ] Tax rates applied appropriately
- [ ] Draft formatted for Odoo compatibility
- [ ] CEO approval noted if >$5K

---

**Skill Status:** 🟢 Active
**Last Execution:** [Auto-populated]
**Total Invoices Prepared:** [Auto-tracked]
**Error Rate:** [<1%]