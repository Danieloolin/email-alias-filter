---
name: email-alias-filter
description: Build privacy-preserving sub-email, alias, catch-all, or secondary mailbox workflows that reduce spam and forward important messages to a main inbox. Use when Codex needs to help plan or configure email aliases, disposable addresses, custom-domain mail routing, Gmail/Outlook filters, forwarding rules, allowlists, blocklists, spam triage, or safe migration from public-facing email addresses to protected primary addresses.
---

# Email Alias Filter

## Goal

Design an email intake layer where public-facing addresses receive mail first, spam is contained there, and only important messages are forwarded or surfaced in the user's primary inbox.

Never ask for or store mailbox passwords, app passwords, recovery codes, OAuth secrets, or private API keys. If provider-specific steps may have changed, verify with current official provider documentation before giving exact UI paths.

## Intake Questions

Collect only what is needed:

- Primary mailbox provider and main address domain, without asking for the full private address unless necessary.
- Alias style: plus addressing, provider alias, secondary mailbox, custom-domain catch-all, or forwarding service.
- Public use cases: shopping, signups, newsletters, job applications, business contact, support, or domain WHOIS/contact forms.
- Importance rules: known senders, domains, keywords, transaction types, attachments, receipts, invoices, security alerts, or customer messages.
- Spam tolerance: forward only high-confidence mail, quarantine uncertain mail, or forward broadly with labels.
- Compliance constraints: business records, regulated data, retention needs, or shared/team access.

## Workflow

1. Classify the user's email setup.
   - Use plus addressing for quick low-risk separation when the provider supports it.
   - Use true aliases or a custom domain when the user needs durable public addresses.
   - Use a separate mailbox when the user wants stronger isolation from spam and data brokers.
   - Use a forwarding service when the user wants per-site aliases and easy shutdown.

2. Design the address map.
   - Create one alias per exposure category, not one universal public alias.
   - Prefer meaningful names such as `shopping@`, `jobs@`, `billing@`, `support@`, or `vendor-name@`.
   - For risky websites, use unique aliases so leaks can be traced and disabled.
   - Keep the primary address private and avoid using it for account registration where possible.

3. Define filtering layers.
   - Layer 1: provider spam filtering on the public/secondary mailbox.
   - Layer 2: allowlist trusted senders and domains.
   - Layer 3: rule-based labels or folders for receipts, newsletters, alerts, invoices, and people.
   - Layer 4: forwarding rules that send only high-value categories to the main inbox.
   - Layer 5: quarantine or review folder for uncertain mail.

4. Draft exact rules.
   - Express rules in provider-neutral logic first.
   - Include sender/domain conditions, subject/body keywords, recipient alias, attachment checks, and negative conditions.
   - Avoid forwarding obvious bulk mail, marketing terms, unsubscribe-heavy mail, and failed authentication notices unless the user asks.
   - Preserve headers when possible so the user can inspect the original sender.

5. Add safety controls.
   - Use two-factor authentication on all mailboxes.
   - Avoid automatic forwarding of password reset emails unless the main inbox is equally secure.
   - Keep a recovery path for the secondary mailbox.
   - Test with sample messages before deleting or auto-archiving anything.
   - Prefer archive/quarantine over deletion for the first 2-4 weeks.

6. Deliver an implementation plan.
   - Provide a concise address map.
   - Provide filter rules in provider-neutral form.
   - Add provider-specific setup steps when the provider is known.
   - Include a test checklist and rollback plan.

## Rule Output Format

When producing rules, use this structure:

```text
Address map
- public-name@example.com: purpose, expected senders, forwarding target

Forward to main inbox
- IF [conditions] THEN forward, label, mark important

Keep in sub-mailbox
- IF [conditions] THEN label/archive/quarantine

Block or disable
- IF [conditions] THEN mark spam/block sender/disable alias

Test plan
- Send sample messages for each rule and verify delivery, labels, and non-forwarding behavior.
```

## Provider Guidance

Read `references/provider-patterns.md` when the user names Gmail, Google Workspace, Outlook, Microsoft 365, iCloud, Proton Mail, Fastmail, SimpleLogin, Addy.io, Cloudflare Email Routing, custom domains, or catch-all routing.

## Quality Bar

The final answer should be usable by a non-technical person but precise enough to configure. Prefer clear steps, reversible changes, and conservative filtering. Flag any limitation that depends on the provider, such as forwarding verification, alias limits, catch-all support, or paid-plan requirements.
