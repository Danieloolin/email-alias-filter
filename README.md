# Email Alias Filter

Email Alias Filter is a portable skill for building a safer email intake system with aliases, sub-mailboxes, forwarding rules, and quarantine folders. It helps keep a private inbox private while still letting important messages reach the right place.

The skill is designed for people who use one public address too often and want a cleaner setup: separate addresses for shopping, billing, security alerts, job applications, newsletters, customer contact, vendor accounts, or risky signups. Instead of forwarding everything to the main inbox, it creates a rule plan that forwards only high-value mail and keeps promotional, suspicious, or low-priority mail in a separate mailbox for review.

## What It Does

- Designs an address map for aliases, sub-mailboxes, custom domains, catch-all addresses, and forwarding services.
- Separates public-facing addresses from the private primary inbox.
- Builds forwarding rules for important mail such as invoices, receipts, account alerts, customer messages, job replies, legal notices, and known contacts.
- Keeps lower-value mail such as promotions, newsletters, cold outreach, social notifications, and shopping ads out of the primary inbox.
- Adds a quarantine path for suspicious or uncertain messages instead of deleting them too early.
- Supports common setups including Gmail, Google Workspace, Outlook, Microsoft 365, iCloud Mail, Proton Mail, Fastmail, SimpleLogin, Addy.io, Cloudflare Email Routing, custom domains, and catch-all routing.
- Produces a test checklist so users can verify labels, forwarding, quarantine behavior, and rollback steps before relying on the rules.

## How It Decides What To Forward

Email Alias Filter uses a conservative routing model:

- Forward high-confidence messages from known people, trusted organizations, financial providers, security systems, schools, employers, healthcare providers, legal contacts, and payment platforms.
- Keep marketing and bulk mail in the sub-mailbox when it includes promotional wording, unsubscribe-heavy content, social notifications, shopping campaigns, or newsletter patterns.
- Quarantine uncertain messages when the sender is unknown, the message has unexpected attachments, the domain looks mismatched, the email asks for urgent payment, or it contains suspicious password-reset or security language.
- Avoid irreversible deletion during the first review period. The recommended starting point is archive, label, quarantine, or disable a leaked alias after confirming the rule behavior.

The result is not a single spam filter. It is a layered intake plan: address design, sender trust, content signals, category labels, forwarding rules, and review folders working together.

## Repository Layout

This repository includes layouts for several agent tools:

- `email-alias-filter/`: Codex-style skill folder.
- `skills/email-alias-filter/`: Hermes/GitHub tap style skill folder.
- `openclaw/email_alias_filter/`: OpenClaw-friendly skill folder using a `snake_case` skill name.
- `install.ps1`: Windows PowerShell one-command installer.
- `install.sh`: macOS/Linux shell one-command installer.

## One-Command Install

These commands clone the repository into a temporary folder, install the selected skill layout, then remove the temporary folder.

### Windows PowerShell

```powershell
$d="$env:TEMP\email-alias-filter-skill"; if (Test-Path $d) { Remove-Item $d -Recurse -Force }; git clone --depth 1 https://github.com/Danieloolin/email-alias-filter.git $d; & "$d\install.ps1" -Agent codex; Remove-Item $d -Recurse -Force
```

Install for OpenClaw:

```powershell
$d="$env:TEMP\email-alias-filter-skill"; if (Test-Path $d) { Remove-Item $d -Recurse -Force }; git clone --depth 1 https://github.com/Danieloolin/email-alias-filter.git $d; & "$d\install.ps1" -Agent openclaw; Remove-Item $d -Recurse -Force
```

Install for Hermes Agent:

```powershell
$d="$env:TEMP\email-alias-filter-skill"; if (Test-Path $d) { Remove-Item $d -Recurse -Force }; git clone --depth 1 https://github.com/Danieloolin/email-alias-filter.git $d; & "$d\install.ps1" -Agent hermes; Remove-Item $d -Recurse -Force
```

### macOS/Linux

```bash
tmp="$(mktemp -d)" && git clone --depth 1 https://github.com/Danieloolin/email-alias-filter.git "$tmp" && bash "$tmp/install.sh" codex && rm -rf "$tmp"
```

Install for OpenClaw:

```bash
tmp="$(mktemp -d)" && git clone --depth 1 https://github.com/Danieloolin/email-alias-filter.git "$tmp" && bash "$tmp/install.sh" openclaw && rm -rf "$tmp"
```

Install for Hermes Agent:

```bash
tmp="$(mktemp -d)" && git clone --depth 1 https://github.com/Danieloolin/email-alias-filter.git "$tmp" && bash "$tmp/install.sh" hermes && rm -rf "$tmp"
```

## Manual Install

### Codex

Copy the Codex skill folder:

```text
email-alias-filter/ -> ~/.codex/skills/email-alias-filter/
```

Then invoke it with:

```text
Use $email-alias-filter to set up a privacy-preserving sub-email workflow that filters spam and forwards important mail to my main inbox.
```

### OpenClaw

Copy the OpenClaw folder:

```text
openclaw/email_alias_filter/ -> ~/.openclaw/skills/email_alias_filter/
```

Then invoke it with:

```text
Use email_alias_filter to design a sub-email setup that forwards important mail and keeps spam out of my main inbox.
```

### Hermes Agent

Copy the Hermes-compatible folder:

```text
skills/email-alias-filter/ -> ~/.hermes/skills/email-alias-filter/
```

If your Hermes setup uses external skill directories, you can also point Hermes at this repository's `skills/` folder.

## Typical Output

The skill produces a practical configuration plan:

```text
Address map
- billing@example.com: invoices, receipts, subscriptions
- security@example.com: login alerts, account changes
- shopping@example.com: ecommerce accounts and promotions

Forward to main inbox
- IF recipient is billing@example.com AND sender is a trusted payment or vendor domain THEN forward, label Billing, mark important.

Keep in sub-mailbox
- IF recipient is shopping@example.com AND message includes sale, promo, deal, unsubscribe, or newsletter wording THEN label Shopping and do not forward.

Quarantine
- IF sender is unknown AND message includes an unexpected attachment, urgent payment request, or suspicious password-reset language THEN move to review folder.

Test plan
- Send sample billing, shopping, newsletter, and suspicious messages.
- Confirm important messages forward.
- Confirm bulk messages stay in the sub-mailbox.
- Confirm suspicious messages go to review.
```

## Safety Notes

- Do not put mailbox passwords, app passwords, recovery codes, OAuth secrets, or API keys into prompts or skill files.
- Enable two-factor authentication on the main mailbox and any forwarding mailbox.
- Do not automatically delete messages when first creating rules.
- Review quarantined messages for two to four weeks before making rules stricter.
- Be careful when forwarding password-reset and account-recovery messages. The destination inbox should be at least as secure as the source mailbox.

## License

MIT
