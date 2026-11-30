# Permissions & Security Standard

**Version:** 1.1
**Date:** Generated with opencode-starter
**Status:** Active. Applies to the team, every contractor, and every project.

**Changelog v1.1:** Section 8 adds a code audit before go-live and an always-check list for APIs.
**Changelog v1.0:** First release: repositories, onboarding/offboarding, access register, accounts, incident response, vulnerability response, server hardening.

---

## 1. Code repositories

- Developers work only in repositories owned by the project and shared with them. No personal forks, copies, mirrors, or uploads of code to other accounts or hosting services.
- AI assistants may be used on code only when the tool is set not to keep or train on the data. Never paste credentials, `.env` values, or real personal data into a prompt, whatever the setting.
- Access is granted per person, through their own account, to the specific repositories their role needs — never a shared account, never organization-wide access.
- Contractors get write access at most. Repository settings, admin rights, and deletion stay with the owners.
- Secrets never go into a repository: `.env` files are git-ignored, and credentials are shared privately at onboarding.
- Two-factor authentication is required on every account with repository access.
- **Commits carry the real author's own git identity** (name and email from their machine's git config). Never override it with a placeholder or shared name (`-c user.name=...`, `--author`), and never add an AI co-author or attribution line. Check with `git log --format="%h %an <%ae>"` before pushing.
- **Commit only your own changes.** Several sessions may edit the same repository, even the same file, at once. Right before committing, run `git status` and `git diff`; stage only the lines you changed (`git add -p`, never `git add .` or a whole file someone else edited); then check that `git diff --cached` shows only your lines. Leave other changes for whoever made them. If a commit already took someone else's lines and is not pushed, undo it with `git reset --soft HEAD~1` and commit again with only your lines.

---

## 2. Onboarding

Grant access only after the developer's proposal or engagement is accepted, and only what the role needs:

| Access | Who gets it |
|---|---|
| Project repository (write) | Every developer on the project |
| Development/staging database and env values | Roles that build against them |
| Production server, database, or hosting panel | DevOps / QA role only, and only when the deployment task requires it |
| Third-party accounts (payments, messaging, platforms) | Only the role integrating that service, via a scoped user or API key — never the owner login |

Record every grant in the access register the same day.

---

## 3. Offboarding

Within **one business day** after a developer's final payment is released, they leave the project, or their contract ends early:

1. Remove them from the project repository.
2. Remove their access to project communication channels.
3. Delete their server keys, database users, and hosting-panel users.
4. Remove or revoke any third-party users or API keys created for them.
5. Rotate any shared secret they could see (database passwords, API keys, tokens) — removing a person doesn't remove what they copied.
6. Get written confirmation that they deleted all local copies of the code and data.
7. Update the access register.

Removal early, for cause, follows the same steps immediately.

---

## 4. Access register and review

- Keep an access register: one row per person per system — person, role, project, system, access level, date granted, date removed.
- **Quarterly (first week of January, April, July, October):** compare the register against actual member lists in the source control host, communication tools, hosting providers, and databases. Remove anything stale and note the review date.
- The quarterly review also covers vulnerability and version checks (Section 8).
- Keep an infrastructure map current: update it in the same session as any infrastructure change (new or removed service, container, port, domain, DNS record, server, firewall rule, deploy path, scheduled job, or outside service). At each review, re-check it with read-only commands and change its last-checked date. Only put facts on the map that were checked live or that a document states.

---

## 5. Accounts and devices

- Two-factor authentication on source control, email, communication, hosting, and every third-party account.
- A password manager for all work credentials; no passwords in chat, documents, or code.
- No shared logins — each person uses their own account so access can be removed individually.
- Work devices have a screen lock and an up-to-date operating system.

---

## 6. Incident response

An incident is any suspected unauthorized access, data leak, lost device holding data, leaked credential, or defacement of a system.

1. **Contain** — revoke affected credentials, take the service offline or restrict it if needed.
2. **Tell the owners immediately**, even before the facts are clear.
3. **Preserve evidence** — keep logs; do not wipe or rebuild until the cause is understood.
4. **Assess** — what data, how many people, whether it includes sensitive personal information.
5. **Notify affected parties without delay.** Where personal data is involved, determine who is the controller and who is the processor, and give the party responsible for notification what they need to meet any legal deadline.
6. **Fix and record** — patch the cause, then write a short incident note: what happened, impact, fix, and what changes to prevent a repeat.

---

## 7. Project risk notes

Every design document's Risks section includes the main security and privacy risks for that project and how the design addresses them. Three to six lines is normal.

---

## 8. Vulnerability response and server hardening

**When a critical vulnerability is announced** (a named advisory in a runtime, database, proxy, framework, or anything else in use), within one business day:

1. **Inventory** what runs it. Check versions with commands, not from memory.
2. **Decide exposure:** is the vulnerable feature reachable from the internet?
3. **Patch or mitigate in order of exposure.** Where no fix exists (end-of-life runtimes), mitigate and write down who is awaited and when it is next checked.
4. **Check for compromise** if the flaw was exploitable before the patch: recently changed files, unexpected processes, provider usage, and logs.
5. **Record it** in the plan, the handbook, and an incident note if a credential or system was exposed.
6. **Get vendor claims in writing.** When a host says a fix was backported, ask it to confirm and record who said it and when.

**Standing rules**

- **Pin container image tags to an exact version or digest.** Never `latest`, never a floating tag, and keep the previous image so you can roll back.
- **Bind services to `127.0.0.1`** unless something else must reach them, and verify with a socket-listing command, not only the firewall. Proxy, container port mappings, and the app's own listen call must all agree.
- **No `.git` folder or `.env` file in a web-reachable folder.** After every deploy to shared hosting, request those URLs; only 403 or 404 passes.
- **No end-of-life runtime on a new deployment.** List existing exceptions with their mitigation and next check date.
- Block compressed request bodies at the proxy for services whose runtime is not yet patched.
- **On shared hosting, read the build date, not just the version number.** Hosts backport fixes without changing the version string.
- **Template env files hold placeholders only**, never a live token, key, or ID.
- **After an OS or runtime upgrade, check the process list before saving it.** Never save an empty list.
- **A credential found in a repository or web folder is treated as leaked:** reset it first, then clean the file.
- Use a supported, patched runtime line, pinned in the project's engine field.
- **An audit report clean is not proof.** Hosting-panel scanners can use a newer advisory feed and count dev dependencies. Check the panel after a deploy and bump flagged packages in the lockfile even when dev-only.
- **Count the runtime inside container images** when patching; an image update is how bundled runtimes get patched.
- **Read the effective proxy config** for directives a named advisory concerns, and compare the package changelog with the advisory IDs, since distributions backport fixes without changing the upstream version.
- **Never run a clean command in a deployed folder** (it holds live uploads and certificates). Deploys arrive from CI and carry what is on the main branch. A spare copy made only for scanning gets no secrets or database access and is deleted afterwards.
- **DNS:** keep each production zone in one controlled place, and export or screenshot every record before changing nameservers or deleting a site or domain. A subdomain can be its own zone, so the parent export alone is not enough.

### Code audit before go-live

- Before a system goes live, and after a major change to sign-in, roles or payments, run a source-code security review. It does not replace the routine vulnerability check above.
- Use a focused review of sign-in, authorization, file uploads and payments by default (the `security-audit` skill in `SKILLS-SETUP.md`). Run a full automated audit only inside a sandbox that has no network access and writes only to a scratch folder.
- Use only a model approved for private code (no retention, no training on input).
- Write results outside the repository. Never commit them or paste them into chat. Work from a copy of the source that excludes environment and key files.
- Treat an unconfirmed lead as a lead until a second person checks it. Handle a confirmed finding under this section.
- Always check: a role or privilege field is never taken from the request body (registration, profile update); administrator accounts are created only by seed or script; uploaded file types come from an allowlist, not the client; files with personal or payment data are served only behind a login.

---

*End of standard.*
