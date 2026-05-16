# Provider Patterns

Use this reference only after identifying the user's provider or routing style. Verify exact UI paths with current official documentation if the user needs click-by-click setup.

## Gmail and Google Workspace

- Plus addressing works as `name+tag@gmail.com` or `user+tag@domain.com` when accepted by the receiving site.
- Gmail filters can match recipient aliases with `to:(user+tag@gmail.com)` and then label, archive, star, mark important, or forward.
- Forwarding usually requires verifying the destination address before rules can forward mail.
- Google Workspace custom domains can use groups, aliases, routing rules, and catch-all addresses depending on admin settings.
- Good pattern: create labels for each alias category, forward only trusted categories, and keep newsletters archived in Gmail.

Example neutral rules:

```text
IF to:(user+billing@gmail.com) AND from:(known-vendor.com OR payment-processor.com)
THEN label "Billing", mark important, forward to main inbox.

IF to:(user+shopping@gmail.com) AND contains unsubscribe OR subject includes sale/promo/deal
THEN label "Shopping/Promos", skip forwarding.
```

## Outlook and Microsoft 365

- Outlook supports aliases on Microsoft accounts and rules in Outlook.com or Exchange/Microsoft 365 mailboxes.
- Microsoft 365 custom domains can use shared mailboxes, distribution groups, aliases, and transport rules depending on tenant configuration.
- Rules can move, categorize, forward, redirect, or stop processing additional rules.
- Use "redirect" only when preserving original sender behavior is important and the account supports it.

Good pattern: use aliases for stable identities, categories for triage, and forwarding rules for security alerts, invoices, and human messages.

## iCloud Mail

- iCloud+ includes Hide My Email for generated aliases and custom email domain support on eligible accounts.
- Hide My Email aliases are useful for per-site signups and can be disabled after a leak.
- Filtering is more limited than full business mail systems, so keep rules simple and use alias shutdown aggressively.

Good pattern: use generated aliases for risky sites, keep important institutions on stable aliases, and forward only from known senders.

## Proton Mail

- Proton Mail supports aliases and custom domains depending on plan.
- SimpleLogin integration is useful for per-site aliases and reverse aliases for replies.
- Use folders/labels plus allowlists. Confirm forwarding availability because plan and product constraints can vary.

Good pattern: use SimpleLogin-style aliases for public exposure, disable leaked aliases, and keep financial/security senders on stable aliases.

## Fastmail

- Fastmail supports aliases, masked email, custom domains, and rich rules on many plans.
- Masked Email is strong for per-site addresses.
- Rules can route by recipient alias, sender, subject, and header-like conditions.

Good pattern: one custom domain for durable public identities, masked addresses for third-party signups, and a review folder for unknown senders.

## SimpleLogin and Addy.io

- These services create forwarding aliases that can be disabled independently.
- They are best for privacy, leak tracing, and high-risk signups.
- Important mail can be forwarded to the main inbox, while suspicious aliases can be paused or deleted.
- Reply support varies by service and configuration; explain reverse aliases when relevant.

Good pattern: generate a unique alias per website, tag the alias by category, and disable it when spam starts.

## Cloudflare Email Routing

- Cloudflare Email Routing can forward custom-domain addresses to destination mailboxes.
- It is forwarding-focused, not a full mailbox with complex spam triage.
- Catch-all routing is useful but risky because it can receive dictionary attacks.

Good pattern: create explicit route addresses for important categories, avoid catch-all unless necessary, and send unknown catch-all mail to a quarantine mailbox instead of the primary inbox.

## Custom Domain and Catch-All

- Custom domains make aliases durable and portable across providers.
- Catch-all addresses catch anything at the domain but can increase spam volume.
- Use explicit aliases for important categories and reserve catch-all for discovery or temporary migration.
- If using catch-all, route unknown addresses to the secondary mailbox and forward only allowlisted senders to the main inbox.

Recommended address categories:

```text
billing@domain.com      invoices, receipts, subscriptions
security@domain.com     account alerts, login notices
jobs@domain.com         recruiting, applications
shopping@domain.com     ecommerce accounts
newsletter@domain.com   newsletters and content
contact@domain.com      public human contact
vendor-name@domain.com  unique high-risk vendor aliases
```

## Spam and Importance Heuristics

Forward high-confidence mail:

- Known people, clients, employers, banks, payment processors, government, healthcare, school, legal, security alerts, invoices, receipts, and time-sensitive verification.

Keep in sub-mailbox:

- Newsletters, promotional language, marketing automation, bulk sender headers, no-reply messages, social notifications, shipping ads, abandoned cart messages, and cold outreach.

Quarantine:

- Unknown sender plus attachment, failed authentication warning, urgent financial language, password reset for an unexpected account, suspicious links, or mismatched sender domain.

Avoid irreversible deletion until the user has reviewed rule behavior for several weeks.
