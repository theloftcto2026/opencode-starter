# Coding Standard

**Version:** 1.0
**Date:** Generated with opencode-starter
**Status:** Active. Reference for backend and API projects.

**Changelog v1.0:** First release: project structure, error handling, database access, list paging, environment config, security, dependency posture, deployment, and design patterns.

---

## 1. Project structure

```
config/        - database and other service connection config
controllers/   - route handler logic
middleware/    - auth, error handling, rate limiting config
routes/        - route definitions, thin, delegating to controllers
services/      - business logic beyond a one-line database query
utils/         - small shared helpers
server.js      - entrypoint: middleware, route mounting, startup
```

Keep routes thin. A route file reads like a table of contents, not logic. Add a layer only when its trigger applies, not "just in case".

---

## 2. Error handling

Use one consistent pattern across the whole app, not ad-hoc `try/catch` in every handler:

- An `asyncHandler` wrapper so a rejected promise reaches central error middleware automatically.
- Custom error classes (`ValidationError`, `NotFoundError`, etc.) that central middleware translates into the right HTTP status and response shape.
- Never send a raw stack trace to the client in production; log it server-side.

---

## 3. Database access

- Use a connection pool, not a single connection. Build in from day one.
- A **query helper**, not direct driver calls in every controller — one place to add logging, error handling, or routing later.
- A **transaction helper** for anything touching more than one table that must succeed or fail as a unit.
- **Graceful pool shutdown** on process exit.
- **Entity-scoped queries** for multi-branch, multi-company, or multi-tenant data: every scoped table carries an `entity_id` column, and handlers go through a scoped helper that always applies the filter. One missed filter is a data leak between clients.
- Build SSL support into database config from day one, gated behind an environment variable that defaults off, so a later host that requires it is not a fire drill.

---

## 4. List endpoints page their results

Any list that can grow with the user's data is paged on the server, never sent whole and filtered in the browser:

- **Query:** `limit` (sensible default and maximum) and `offset`, validated. Search and filters run in the query, not after it.
- **Response:** the page plus `total` matching rows. Whole-dataset totals a screen needs are computed server-side and returned alongside.
- **Order:** always end `ORDER BY` with a unique column so rows do not repeat or vanish between pages.
- Lookups by code (barcode scans, duplicate checks) use an exact-match filter, not a loaded list.
- Exceptions: small fixed lists and data an offline client must hold in full are returned whole.

Know the query protocol of your driver: some database drivers reject `LIMIT`/`OFFSET` as bound parameters under prepared statements. Route such queries through the plain-text path automatically in one shared helper rather than requiring every handler to remember.

---

## 5. Environment variables

- **Never commit `.env`.** Commit `example.env` with every key present and dummy or empty values — never a live token, key, or ID. Copy and fill it to stand up a new environment.
- Double-check every URL and hostname character by character before deploying, especially values copied between environments. A single stray character can silently break CORS with no error until a real browser hits it.
- Do not copy environment-specific values verbatim between deployments. A port or callback URL correct on one host can be wrong on another and fail only on a specific code path.
- A process restart does not always reload environment changes. Use the tool's documented reload or a fresh delete-and-start when `.env` changed.

---

## 6. CORS

- Set allowed origins explicitly via an environment variable, parsed into an array. Never a wildcard in production.
- Include every real domain that calls the API — bare domain, `www`, and subdomains — as separate entries. A missing `www` variant breaks silently for visitors on that variant.
- WebSocket connections need their own care: a reverse proxy needs `Upgrade`/`Connection: upgrade` headers set explicitly on the relevant location, or upgrades fail with no CORS error and no obvious symptom.

---

## 7. File uploads

- Local disk storage via a multipart library, referenced by path in the database, is a reasonable default for a single-server deployment with modest upload volume.
- Consider object storage when the app must run on more than one server, upload volume threatens disk space, files need signed or CDN URLs, or compliance demands geographic redundancy. Do not design for it preemptively; revisiting later is a known migration, not a catastrophe.
- **Validate actual file content, not just the claimed extension or MIME type.** Both are controlled by the uploader. A renamed HTML or SVG file can execute embedded script if it is ever served back and opened.
- With disk storage, validation happens **after** the file is written: read its first bytes back and check a magic-byte signature. Use a signature-detection library (note some are ESM-only). It cannot validate plain-text formats — accept those on extension alone. Office documents are ZIP archives internally; treating `zip` as valid for a claimed `.docx` is correct.
- Check every upload configuration separately; one fix does not cover the whole app. Do not apply the fix reflexively to an endpoint that accepts any file by design and never stores or serves it back.

---

## 8. Security baseline

- Security headers middleware on every project.
- Rate limiting on every public-facing route; higher limits for authenticated routes.
- A dedicated, least-privilege database user for the application, not an admin account.
- Secrets only ever in environment variables — never hardcoded, never committed.
- Input validation on anything user-supplied before it reaches a query or file operation.
- Personal-data masking in logs: never write full passwords, tokens, government IDs, card numbers, or full contact details.
- Admin action audit logging: who did what to which record, and when.
- Regular backups with a restore actually tested once before go-live.
- Health-check endpoint that reports real status (database connectivity), not just that the process is running.
- Listen on loopback by default so the API is reachable only through the reverse proxy; set a bind host only when another host must connect directly.

---

## 9. Dependencies

- **No known high or critical vulnerability goes to production.** Run an audit before every deploy and after any dependency change; block on high or critical findings until fixed, removed, or documented as not exploitable in your usage.
- Re-audit live projects at least monthly even when nothing changed; new advisories are published against old versions.
- Turn on automated dependency alerts for every repository.
- Commit the lockfile and install on servers from it, so servers run exactly the audited versions.
- Before adding a package, check it is maintained and that the audit is clean after installing. Fewer dependencies mean fewer advisories.
- Before a major-version bump, read the release notes for actual breaking changes, confirm compatibility with the runtime, and test the affected functionality after deploying — a clean audit proves the vulnerability is patched, not that the feature still works.
- Before a bulk update, run it on the actual target environment. A stale local lockfile can reconcile far more of the tree than intended; check the real diff, not the summary line.
- Check whether a flagged dependency is actually used before upgrading. Removing a confirmed-dead dependency is safer than a major-version bump of something nothing imports.
- Restart every process sharing the affected dependencies, not just the one most obviously related — shared modules stay loaded in memory in sibling processes.

---

## 10. Design patterns — use one when its trigger applies

The default is the simple structure in Section 1. Add a layer only when the trigger below is true, and name it in the design document.

| Pattern | Use it when | Rule |
|---|---|---|
| Adapter + Factory | An outside service could change or have alternatives: payments, SMS, email, storage | One interface and one file per provider, plus a small factory choosing from a setting. Define the interface before the first provider |
| Timeout, retry, circuit breaker | Any call to an outside service that can fail or slow down | One shared helper used by all such calls; retry only safe (idempotent) calls |
| Idempotency | Webhooks and payments | Store provider name and reference with each record; use an idempotency key so a repeated webhook does not post twice |
| Strategy | A rule varies by client or setting: tax, discounts, pricing, fees | One function per variant chosen by a setting, not `if` chains in a controller |
| Observer (internal events) | One action triggers several side effects: notify, record, post | A small event emitter for domain events; optional until a controller calls three or more services |
| Repository | The project must support more than one database engine, or data code needs its own tests | Skip by default; thin controllers with a query helper are the standard |
| Singleton | Shared pool, logger, config | Already provided by module caching. Do not write a Singleton class |
| Builder, CQRS | Almost never | Only with a specific reason recorded in the design document |

**Permissions for multi-user systems:** check named permissions (for example `invoices.edit`) mapped from roles, not lists of role IDs in routes. Partner-only or simple internal routes may keep a simple role check. Record who did what in the audit log for every role.

---

## 11. Deployment

- Use a process manager, not a bare process in a terminal session. Configure startup on reboot and verify with an actual reboot.
- Deploy by pushing from CI (for example rsync), not by pulling on the server. Exclude secrets, certificates, uploads, logs, dependencies, and VCS metadata; never use `--delete` on a folder holding live data. Install from the lockfile and reload every affected process.
- Be aware of genuinely slow startup sequences before assuming a crash.
- A live bot, poller, or persistent external connection must never run in two places at once. Leave its credentials disabled in a new environment until the old process is confirmed stopped.
- Check the process list after a runtime upgrade; an empty list needs restoring before saving.

---

*End of standard.*
