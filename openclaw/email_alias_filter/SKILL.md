---
name: email_alias_filter
description: Build privacy-preserving sub-email, alias, catch-all, or secondary mailbox workflows that reduce spam and forward important messages to a main inbox. Use when OpenClaw needs to help plan or configure email aliases, disposable addresses, custom-domain mail routing, Gmail/Outlook filters, forwarding rules, allowlists, blocklists, spam triage, or safe migration from public-facing email addresses to protected primary addresses.
---

# Email Alias Filter

## Goal

Design an email intake layer where public-facing addresses receive mail first, spam is contained there, and only important messages are forwarded or surfaced in the user's primary inbox.

Never ask for or store mailbox passwords, app passwords, recovery codes, OAuth secrets, or private API keys. If provider-specific steps may have changed, verify with current official provider documentation before giving exact UI paths.

## Workflow

1. Ask for the provider, alias style, public use cases, importance rules, spam tolerance, and compliance constraints.
2. Choose the best alias model: plus addressing, provider alias, secondary mailbox, custom-domain catch-all, or forwarding service.
3. Create an address map with one alias per exposure category.
4. Define filtering layers: spam filter, allowlist, labels/folders, forwarding, and quarantine.
5. Forward only high-confidence mail to the main inbox.
6. Keep uncertain messages in the sub-mailbox for review before deletion.
7. Produce setup steps, provider caveats, a test checklist, and rollback guidance.

## Provider Guidance

Use these patterns:

- Gmail/Google Workspace: match aliases with recipient filters such as `to:(user+tag@gmail.com)`, label categories, and verify forwarding addresses before forwarding rules are enabled.
- Outlook/Microsoft 365: use aliases, categories, rules, shared mailboxes, distribution groups, or transport rules depending on account type.
- iCloud: use Hide My Email for risky signups and keep filtering simple.
- Proton Mail: use aliases or SimpleLogin-style forwarding where available; confirm forwarding support by plan.
- Fastmail: use aliases, masked email, custom domains, and rules.
- SimpleLogin/Addy.io: create per-site aliases, disable leaked aliases, and explain reverse aliases when the user needs to reply.
- Cloudflare Email Routing: use explicit routes over catch-all; send unknown catch-all mail to quarantine instead of the primary inbox.
- Custom domain: prefer explicit aliases for important categories and use catch-all only when necessary.

## Rule Output Format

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

## Quality Bar

Make the final answer usable by a non-technical person but precise enough to configure. Prefer reversible settings, conservative forwarding, and quarantine over deletion for the first 2-4 weeks.
